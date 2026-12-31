"""Exercise the scripts in an isolated directory, never the working copy."""
import os
from pathlib import Path
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory
import tomllib
import unittest
from zipfile import ZipFile

from test_template import ROOT


class ReleaseTest(unittest.TestCase):
    def setUp(self):
        scratch = TemporaryDirectory()
        self.addCleanup(scratch.cleanup)
        self.folder = Path(scratch.name) / "source"
        self.folder.mkdir()
        listing = ROOT / "scripts/release-files.txt"
        for row in listing.read_text("utf-8").splitlines():
            if not row or row.startswith("#"):
                continue
            path = Path(row.split()[0])
            self.assertFalse(path.is_absolute() or ".." in path.parts)
            dest = self.folder / path
            dest.parent.mkdir(exist_ok=True, parents=True)
            shutil.copyfile(ROOT / path, dest)
        self.version = self.package(self.folder)["version"]
        self.archive = self.folder / f"dist/hpu-thesis-v{self.version}.zip"

    @staticmethod
    def package(directory):
        return tomllib.loads((directory / "typst.toml").read_text("utf-8"))["package"]

    def command(self, script, *args, ok=True):
        result = subprocess.run(
            [sys.executable, "-B", str(self.folder / "scripts" / script), *args],
            cwd=self.folder.parent, encoding="utf-8", capture_output=True,
            env=dict(os.environ, PYTHONUTF8="1"),
        )
        self.assertEqual(result.returncode == 0, ok, result.stdout + result.stderr)
        return result

    def test_shared_info_updates_all_documents_and_blocks_release(self):
        import pymupdf
        info = self.folder / "info.typ"
        info.write_text(info.read_text("utf-8").replace("示例学生", "同步样例"), "utf-8")
        self.command("build.py")
        for stem in ("main", "proposal", "midterm"):
            with pymupdf.open(self.folder / f"build/{stem}.pdf") as doc:
                self.assertIn("同步样例", doc[0].get_text())
                if stem != "main":
                    self.assertEqual(len(doc), 1)
        self.assertIn("info.typ", self.command("release.py", ok=False).stderr)

    def test_failed_build_preserves_previous_pdf(self):
        self.command("build.py")
        output = self.folder / "build/main.pdf"
        data = output.read_bytes()
        self.assertTrue(data.startswith(b"%PDF-"))
        (self.folder / "main.typ").write_text('#panic("intentional")', "utf-8")
        self.command("build.py", ok=False)
        self.assertEqual(data, output.read_bytes())

    def test_whitelist_and_no_overwrite(self):
        (self.folder / "notes.docx").write_bytes(b"exclude")
        (self.folder / "assets/examples/draft.typ").write_bytes(b"exclude")
        (self.folder / "build").mkdir()
        (self.folder / "build/main.pdf").write_bytes(b"stale")
        self.command("release.py")
        with ZipFile(self.archive) as z:
            prefix = f"v{self.version}/"
            self.assertTrue(all(n.startswith(prefix) for n in z.namelist()))
            self.assertTrue(z.read(prefix + "build/main.pdf").startswith(b"%PDF-"))
            for name in ("info.typ", "proposal.typ", "midterm.typ", "lib.typ",
                         "build/proposal.pdf", "build/midterm.pdf"):
                self.assertIn(prefix + name, z.namelist())
            self.assertIn(prefix + "scripts/release-files.txt", z.namelist())
            self.assertFalse(any("draft" in n or n.endswith(".docx") for n in z.namelist()))
        original = self.archive.read_bytes()
        self.command("release.py", ok=False)
        self.assertEqual(self.archive.read_bytes(), original)

    def test_modified_example_is_blocked(self):
        with (self.folder / "main.typ").open("a", encoding="utf-8") as f:
            f.write("\n// local change\n")
        result = self.command("release.py", ok=False)
        self.assertIn("main.typ", result.stderr)
        self.assertFalse(self.archive.exists())

    def test_next_version_is_separate(self):
        a, b, c = map(int, self.version.split("."))
        future = f"{a}.{b}.{c + 1}"
        self.command("release.py", "--next", future)
        destination = self.folder.parent / f"v{future}"
        self.assertEqual(self.package(destination)["version"], future)
        self.assertTrue((destination / "build/main.pdf").is_file())
        self.assertEqual(self.package(self.folder)["version"], self.version)
        self.assertFalse(self.archive.exists())
        self.command("release.py", "--next", future, ok=False)
        self.command("release.py", "--next", self.version, ok=False)
        self.command("release.py", "--next", "../new", ok=False)
