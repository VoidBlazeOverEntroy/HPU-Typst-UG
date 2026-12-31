"""Create a local ZIP or start a new version from the reviewed template files."""
import argparse
from hashlib import sha256
from pathlib import Path
import re
import shutil
import sys
from tempfile import TemporaryDirectory
import tomllib
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

sys.dont_write_bytecode = True
from build import ENTRIES, ROOT, build


def version_key(version):
    if not re.fullmatch(r"(?:0|[1-9][0-9]*)(?:\.(?:0|[1-9][0-9]*)){2}", version):
        raise SystemExit(f"Expected a version like 1.0.1, got {version!r}")
    return tuple(map(int, version.split(".")))


def reviewed_files():
    # Only named files enter staging. Never collect an entire user directory.
    manifest = ROOT / "scripts/release-files.txt"
    paths = set()
    for line in manifest.read_text("utf-8").splitlines():
        if not line.strip() or line.startswith("#"):
            continue
        name, *checksum = line.split()
        path = ROOT / name
        if (not name.isascii() or path.resolve() != path or not path.is_file()
                or ".." in Path(name).parts or not path.is_relative_to(ROOT)
                or name != path.relative_to(ROOT).as_posix() or name in paths):
            raise SystemExit(f"Invalid, duplicate or missing release file: {name}")
        data = path.read_bytes()
        if name in {f"{stem}.typ" for stem in (*ENTRIES, "info")} or name.startswith("assets/") or checksum:
            # Treat Windows and Unix line endings as identical in text files.
            content = data if name.endswith(".png") else data.replace(b"\r\n", b"\n")
            if checksum != [sha256(content).hexdigest()]:
                raise SystemExit(f"Review required before packaging changed file: {name}")
        paths.add(name)
        yield name, data


def start_version(folder, current, future):
    config = folder / "typst.toml"
    old = f'version = "{current}"'
    text = config.read_text("utf-8")
    if text.count(old) != 1:
        raise SystemExit("Expected a single package version line in typst.toml")
    config.write_text(text.replace(old, f'version = "{future}"'), "utf-8", newline="\n")
    changelog = folder / "CHANGELOG.md"
    title, body = changelog.read_text("utf-8").split("\n", 1)
    changelog.write_text(f"{title}\n\n## v{future}\n{body}", "utf-8", newline="\n")


def archive(folder, paths, destination):
    # Compare every staged file with the ZIP before publishing the local copy.
    temp = folder.parent / "archive.zip"
    with ZipFile(temp, "x") as output:
        for name in sorted(paths):
            info = ZipInfo(f"{folder.name}/{name}")
            info.external_attr = 0o100644 << 16
            output.writestr(info, (folder / name).read_bytes(), compress_type=ZIP_DEFLATED)
    with ZipFile(temp) as output:
        for name in paths:
            if output.read(f"{folder.name}/{name}") != (folder / name).read_bytes():
                raise SystemExit(f"ZIP verification failed: {name}")
    destination.parent.mkdir(exist_ok=True)
    with temp.open("rb") as source, destination.open("xb") as target:
        shutil.copyfileobj(source, target)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--next", metavar="X.Y.Z", help="create a sibling version directory")
    args = parser.parse_args()
    current = tomllib.loads((ROOT / "typst.toml").read_text("utf-8"))["package"]["version"]
    key = version_key(current)
    if args.next is not None:
        if version_key(args.next) <= key:
            raise SystemExit("The new version must be greater than the current one.")
        target = ROOT.parent / f"v{args.next}"
    else:
        target = ROOT / f"dist/hpu-thesis-v{current}.zip"
    if target.exists():
        raise SystemExit(f"Refusing to overwrite {target.name}")

    with TemporaryDirectory(dir=ROOT.parent if args.next else None) as temp:
        folder = Path(temp) / f"v{args.next or current}"
        paths = []
        for name, data in reviewed_files():
            path = folder / name
            path.parent.mkdir(exist_ok=True, parents=True)
            path.write_bytes(data)
            paths.append(name)
        if args.next:
            start_version(folder, current, args.next)
        else:
            log = (folder / "CHANGELOG.md").read_text("utf-8").splitlines()
            if f"## v{current}" not in log:
                raise SystemExit("Missing version heading in CHANGELOG.md")
        build(folder, strict=True)
        if args.next:
            folder.rename(target)
        else:
            archive(folder, paths + [f"build/{stem}.pdf" for stem in ENTRIES], target)
    print(target)


if __name__ == "__main__":
    main()
