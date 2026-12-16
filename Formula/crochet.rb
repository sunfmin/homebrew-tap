class Crochet < Formula
  # audience: agent
  desc "Compiles crochet patterns written as text, checks them and derives every chart"
  homepage "https://github.com/sunfmin/crochet"
  version "0.1.18"

  depends_on :macos
  depends_on "ffmpeg"

  on_arm do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.18/crochet-0.1.18-macos-arm64.tar.gz"
    sha256 "3721a60a29f98d7078f957f6b51c1a11879216e6989dc1d0ef06683a7a811754"
  end
  on_intel do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.18/crochet-0.1.18-macos-x86_64.tar.gz"
    sha256 "4c456d7672108e42d692d00f75b3e36ffa380e16e12c66fab633bc7d6e0ca5d3"
  end

  def install
    bin.install "crochet"
  end

  def caveats
    <<~EOS
      The crochet app, for people, is the cask crochet-app, of the same version:
        brew install --cask --appdir=~/Applications sunfmin/tap/crochet-app

      `crochet photo` renders through Blender, which Homebrew installs as a cask:
        brew install --cask --appdir=~/Applications blender
    EOS
  end

  test do
    assert_equal "crochet #{version}", shell_output("#{bin}/crochet --version").strip
  end
end
