class Skiff < Formula
  desc "Structured kubernetes diff"
  homepage "https://github.com/nhomble/skiff"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nhomble/skiff/releases/download/v0.3.0/skiff-darwin-arm64"
      sha256 "18effa385ff1d69aad4807428e1c22b64c29273ead5440b99ce145ef3e927c1d"
    end
    on_intel do
      url "https://github.com/nhomble/skiff/releases/download/v0.3.0/skiff-darwin-amd64"
      sha256 "2a15bf2139cc3b173a203d5215b0d36d600e620176c9637685279acc3b2acc9b"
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
