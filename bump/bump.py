#!/usr/bin/env python3
"""Point a formula at a release tag and refresh its checksums.

Usage: bump.py <formula.rb> <tag>

Every GitHub release URL in the formula is moved to <tag> and downloaded, and
the sha256 on the following line is replaced. The formula is only written if
every download succeeds.
"""

import hashlib
import pathlib
import re
import subprocess
import sys
import tempfile

TAG = re.compile(r"v\d+\.\d+\.\d+(?:[-+.][0-9A-Za-z.+-]+)?")
VERSION = re.compile(r'^(\s*version ")[^"]+(")', re.M)
RELEASE_URL = re.compile(r'url "https://github\.com/[^/"]+/[^/"]+/releases/download/')
ASSET = re.compile(
    r'(url ")(https://github\.com/[^/"]+/[^/"]+/releases/download/)[^/"]+/([^/"]+)'
    r'("\s*\n\s*sha256 ")[0-9a-f]*(")'
)


class BumpError(Exception):
    pass


def download(url):
    with tempfile.TemporaryDirectory() as tmp:
        path = pathlib.Path(tmp) / "asset"
        result = subprocess.run(
            ["curl", "-fsSL", "--retry", "5", "--retry-delay", "5", "-o", path, url]
        )
        if result.returncode != 0:
            raise BumpError(f"could not download {url}")
        return path.read_bytes() if path.exists() else b""


def bump(text, tag, fetch=download):
    if not TAG.fullmatch(tag):
        raise BumpError(f"invalid release tag: {tag}")

    text, versions = VERSION.subn(rf"\g<1>{tag[1:]}\g<2>", text)
    if versions != 1:
        raise BumpError(f"expected one version line, found {versions}")

    def refresh(match):
        prefix, base, asset, middle, end = match.groups()
        url = f"{base}{tag}/{asset}"
        data = fetch(url)
        if not data:
            raise BumpError(f"empty download: {url}")
        sha = hashlib.sha256(data).hexdigest()
        print(f"{asset}: {sha}")
        return f"{prefix}{url}{middle}{sha}{end}"

    urls = len(RELEASE_URL.findall(text))
    text, assets = ASSET.subn(refresh, text)
    if assets == 0 or assets != urls:
        raise BumpError(f"found {urls} release URLs, but {assets} followed by a sha256")
    return text


def main():
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    path = pathlib.Path(sys.argv[1])
    try:
        path.write_text(bump(path.read_text(), sys.argv[2]))
    except (BumpError, OSError) as e:
        sys.exit(f"::error::{e}")


if __name__ == "__main__":
    main()
