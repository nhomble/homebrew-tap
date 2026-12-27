class Disco < Formula
  desc "Draw numbers as moving pictures in your terminal"
  homepage "https://github.com/nhomble/disco"
  url "https://github.com/nhomble/disco/releases/download/v0.1.0/disco-darwin-arm64"
  sha256 "b4a499858f00147c44c729e8ec3403f3ed72f2043023e30ea91f48a21aece4e6"
  version "0.1.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_intel do
      url "https://github.com/nhomble/disco/releases/download/v0.1.0/disco-darwin-amd64"
      sha256 "1143de6d41e883cfd220c6bca8524dc12f0ec24d1ca873c6b47f88d2ee406548"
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
