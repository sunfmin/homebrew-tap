class Crochet < Formula
  desc "Compiles crochet patterns written as text, checks them and derives every chart"
  homepage "https://github.com/sunfmin/crochet"
  version "0.1.6"

  depends_on :macos
  depends_on "ffmpeg"

  on_arm do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.6/crochet-0.1.6-macos-arm64.tar.gz"
    sha256 "cf6599e1dc5ab30b83a54730aa1ecc064e14bf0ee4a602efafc44be45df7cf3c"
  end
  on_intel do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.6/crochet-0.1.6-macos-x86_64.tar.gz"
    sha256 "796c93b50407b99dac3652abb59316993f8c814ef8e0fe08d9ec21e02a3cb10b"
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
