class GitTimeline < Formula
  desc "Git plugin to print a timeline of changes across a repo and its submodules"
  homepage "https://github.com/nhomble/git-timeline"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nhomble/git-timeline/releases/download/v0.1.0/git-timeline-darwin-arm64"
      sha256 "5bde139eddbf435719d935946cc52469f8fb332424bd7f2f40802ec5952806c2"
    end
    on_intel do
      url "https://github.com/nhomble/git-timeline/releases/download/v0.1.0/git-timeline-darwin-amd64"
      sha256 "5093a44333ed485a3dae75eeb31757e594163bfcd5f18fd28f7f1dda6656f27f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nhomble/git-timeline/releases/download/v0.1.0/git-timeline-linux-arm64"
      sha256 "788271780b5799d4f146a61ce9da25b874cd4954f9a0c785472910d8269859d5"
    end
    on_intel do
      url "https://github.com/nhomble/git-timeline/releases/download/v0.1.0/git-timeline-linux-amd64"
      sha256 "4f10477ecc1be562791fab7f65052514580a792cc7ba8474fc12b54bb40c20d1"
    end
  end

  def install
    bin.install Dir["git-timeline-*"].first => "git-timeline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-timeline --version")
  end
end
