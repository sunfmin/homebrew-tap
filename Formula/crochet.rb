class Crochet < Formula
  # audience: agent
  desc "Compiles crochet patterns written as text, checks them and derives every chart"
  homepage "https://github.com/sunfmin/crochet"
  version "0.1.20"

  depends_on :macos
  depends_on "ffmpeg"

  on_arm do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.20/crochet-0.1.20-macos-arm64.tar.gz"
    sha256 "62b2414dc8984fe096c962d2c30cf5ac6ee8d24f51191b2cff47d19d8c78a49c"
  end
  on_intel do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.20/crochet-0.1.20-macos-x86_64.tar.gz"
    sha256 "c9dde3202de47be6634b1c44ed52c7732c584c8ecd90d9a47cade3cadb457522"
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
