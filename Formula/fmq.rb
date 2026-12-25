class Fmq < Formula
  desc "Jq for markdown frontmatter"
  homepage "https://github.com/nhomble/fmq"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nhomble/fmq/releases/download/v0.2.2/fmq-aarch64-apple-darwin.tar.gz"
      sha256 "c13a5718bfee3550c24c01a5b6c8b29c4adc82b1af2496583c3b7dbbd977f216"
    end
    on_intel do
      url "https://github.com/nhomble/fmq/releases/download/v0.2.2/fmq-x86_64-apple-darwin.tar.gz"
      sha256 "c36df5e9b628452a07f7ecfe7d977de27b82d2f8c9a082c734b008865fd85ba8"
    end
  end

  def install
    bin.install "fmq"
  end

  test do
    assert_match "fmq", shell_output("#{bin}/fmq --help 2>&1")
  end
end
