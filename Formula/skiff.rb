class Skiff < Formula
  desc "Structured kubernetes diff"
  homepage "https://github.com/nhomble/skiff"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nhomble/skiff/releases/download/v0.3.1/skiff-darwin-arm64"
      sha256 "8d1f98f28b03f63666dbb04d16c38c9347517112e3947fb067a85f4c6f6c1b59"
    end
    on_intel do
      url "https://github.com/nhomble/skiff/releases/download/v0.3.1/skiff-darwin-amd64"
      sha256 "22c903b24442a038b20fe71665bc1a2daee52ccd006bae8d61f6084c1515449e"
    end
  end

  def install
    # brew stages the downloaded file with its URL-derived name (e.g. skiff-darwin-arm64)
    binary = Dir["skiff-*"].first
    bin.install binary => "skiff"
  end

  test do
    assert_match "before.yaml", shell_output("#{bin}/skiff --help 2>&1")
  end
end
