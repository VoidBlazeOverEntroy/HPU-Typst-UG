"""Compile all three examples, preserving the last successful PDF if compilation fails."""
from pathlib import Path
import shutil
import sys
import subprocess
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[1]


ENTRIES = ("main", "proposal", "midterm")


def build(root=ROOT, *, strict=False):
    typst = shutil.which("typst")
    if not typst:
        raise SystemExit("Typst was not found on PATH.")
    output = root / "build"
    output.mkdir(exist_ok=True)
    with TemporaryDirectory(dir=output) as folder:
        for stem in ENTRIES:
            pdf = Path(folder) / f"{stem}.pdf"
            args = [typst, "compile", "--root", ".", f"{stem}.typ", str(pdf)]
            result = subprocess.run(args, cwd=root, stderr=subprocess.PIPE)
            if result.stderr:
                sys.stderr.buffer.write(result.stderr)
            if result.returncode or (strict and result.stderr):
                raise SystemExit(f"{stem}.typ failed. Previous PDFs are unchanged.")
        for stem in ENTRIES:
            (Path(folder) / f"{stem}.pdf").replace(output / f"{stem}.pdf")
    return output


if __name__ == "__main__":
    print(build())
