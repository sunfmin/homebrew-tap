class Crochet < Formula
  desc "Compiles crochet patterns written as text, checks them and derives every chart"
  homepage "https://github.com/sunfmin/crochet"
  version "0.1.7"

  depends_on :macos
  depends_on "ffmpeg"

  on_arm do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.7/crochet-0.1.7-macos-arm64.tar.gz"
    sha256 "e7fa540247e79a24727fa59694764ce6ad85efe4023ea571ee8ddc1e1f17163d"
  end
  on_intel do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.7/crochet-0.1.7-macos-x86_64.tar.gz"
    sha256 "41bb1d791bcc66d3a7ead52f1c791cd6958bddd3c4119cb5995d9f899f716417"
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
