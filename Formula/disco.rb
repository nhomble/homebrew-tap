class Disco < Formula
  desc "Music visualizer for the terminal"
  homepage "https://github.com/nhomble/disco"
  url "https://github.com/nhomble/disco/releases/download/v0.1.1/disco-darwin-arm64"
  sha256 "89dd2ec7e8af999d561bed2fa90ddf920b9d015b67119751adaf9dd8d8ad286d"
  version "0.1.1"
  license "MIT"

  depends_on :macos

  on_macos do
    on_intel do
      url "https://github.com/nhomble/disco/releases/download/v0.1.1/disco-darwin-amd64"
      sha256 "839c4f3f67cda9ca1ea7b4d4aed5b4bf754dc267d7e61e2644a278f75a983829"
    end
  end

  def install
    # brew stages the downloaded file with its URL-derived name (e.g. disco-darwin-arm64)
    binary = Dir["disco-*"].first
    chmod 0755, binary
    bin.install binary => "disco"
  end

  test do
    assert_match "usage: producer | disco", shell_output("#{bin}/disco -h 2>&1")
  end
end
