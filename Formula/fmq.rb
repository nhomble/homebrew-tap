class Fmq < Formula
  desc "Jq for markdown frontmatter"
  homepage "https://github.com/nhomble/fmq"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nhomble/fmq/releases/download/v0.2.1/fmq-aarch64-apple-darwin.tar.gz"
      sha256 "f93602ad3a75d828a26bb9cbefc6b6dcbac814eac940ae26dfa91ec844dfde4c"
    end
    on_intel do
      url "https://github.com/nhomble/fmq/releases/download/v0.2.1/fmq-x86_64-apple-darwin.tar.gz"
      sha256 "ea1d3a83c4c6fadf852d0cbb0261f23ffcafb9c0c7441528b6f46a5bdf67fda7"
    end
  end

  def install
    bin.install "fmq"
  end

  test do
    assert_match "fmq", shell_output("#{bin}/fmq --help 2>&1")
  end
end
