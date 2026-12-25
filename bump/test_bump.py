import hashlib
import unittest

from bump import BumpError, bump

BASE = "https://github.com/me/tool/releases/download"
FORMULA = f"""class Tool < Formula
  version "0.1.0"
  on_macos do
    on_arm do
      url "{BASE}/v0.1.0/tool-arm64"
      sha256 "{'a' * 64}"
    end
    on_intel do
      url "{BASE}/v0.1.0/tool-amd64.tar.gz"
      sha256 "{'b' * 64}"
    end
  end
end
"""


def fetch(url):
    return url.encode()


class BumpTest(unittest.TestCase):
    def test_updates_version_urls_and_checksums(self):
        out = bump(FORMULA, "v0.2.0", fetch)
        self.assertIn('version "0.2.0"', out)
        self.assertNotIn("0.1.0", out)
        for asset in ("tool-arm64", "tool-amd64.tar.gz"):
            url = f"{BASE}/v0.2.0/{asset}"
            sha = hashlib.sha256(url.encode()).hexdigest()
            self.assertIn(f'url "{url}"\n      sha256 "{sha}"', out)

    def test_is_idempotent(self):
        once = bump(FORMULA, "v0.2.0", fetch)
        self.assertEqual(bump(once, "v0.2.0", fetch), once)

    def test_rejects_empty_download(self):
        with self.assertRaisesRegex(BumpError, "empty download"):
            bump(FORMULA, "v0.2.0", lambda url: b"")

    def test_rejects_bad_tags(self):
        for tag in ("0.2.0", "main", 'v0.2.0"; id #', "v0.2.0\n", ""):
            with self.subTest(tag=tag), self.assertRaisesRegex(BumpError, "tag"):
                bump(FORMULA, tag, fetch)

    def test_rejects_url_without_checksum(self):
        text = FORMULA.replace(f'      sha256 "{"b" * 64}"\n', "")
        with self.assertRaisesRegex(BumpError, "2 release URLs, but 1"):
            bump(text, "v0.2.0", fetch)

    def test_rejects_formula_without_version(self):
        text = FORMULA.replace('  version "0.1.0"\n', "")
        with self.assertRaisesRegex(BumpError, "version line"):
            bump(text, "v0.2.0", fetch)


if __name__ == "__main__":
    unittest.main()
