class Bpm < Formula
  desc "Print the tempo of whatever your machine is playing"
  homepage "https://github.com/nhomble/bpm"
  url "https://github.com/nhomble/bpm/releases/download/v0.1.0/bpm-darwin-arm64"
  sha256 "58817d84d97ea7db895b828c6ee4538a5940b0ccfe55c2fbe577827e8048f030"
  version "0.1.0"
  license "MIT"

  depends_on macos: :sonoma

  on_macos do
    on_intel do
      url "https://github.com/nhomble/bpm/releases/download/v0.1.0/bpm-darwin-amd64"
      sha256 "47014ac9f6cf446e059ee66442c48fe9a549bb319c7ed83401f62b9111d22db2"
    end
  end

  conflicts_with "bpm-tools", because: "both install a `bpm` binary"

  def install
    # brew stages the downloaded file with its URL-derived name (e.g. bpm-darwin-arm64)
    binary = Dir["bpm-*"].first
    chmod 0755, binary
    bin.install binary => "bpm"
  end

  test do
    assert_match "usage: bpm", shell_output("#{bin}/bpm -h 2>&1")
  end
end
