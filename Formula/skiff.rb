class Skiff < Formula
  desc "Structured kubernetes diff"
  homepage "https://github.com/nhomble/skiff"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nhomble/skiff/releases/download/v0.2.1/skiff-darwin-arm64"
      sha256 "beecf5d28b01b0ca3d20159548b39b63ec5b69315cce277089938521e737aea3"
    end
    on_intel do
      url "https://github.com/nhomble/skiff/releases/download/v0.2.1/skiff-darwin-amd64"
      sha256 "fdd80df36e0ae5c21f597c4cddeeec9f5d52e5367fcaf58c6ebe9eb73ccc0dce"
    end
  end

  def install
    # brew stages the downloaded file with its URL-derived name (e.g. skiff-darwin-arm64)
    binary = Dir["skiff-*"].first
    bin.install binary => "skiff"
  end

  test do
    # skiff prints usage and exits 1 when called without args
    assert_match "before.yaml", shell_output("#{bin}/skiff --help 2>&1", 1)
  end
end
