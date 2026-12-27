class Crochet < Formula
  # audience: agent
  # agent-when: Use when writing, checking, importing or drawing a crochet pattern: its chart, 3D shape, translated terms or tutorial.
  desc "Compiles crochet patterns written as text, checks them and derives every chart"
  homepage "https://github.com/sunfmin/crochet"
  version "0.1.35"

  depends_on :macos
  depends_on "ffmpeg"

  on_arm do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.35/crochet-0.1.35-macos-arm64.tar.gz"
    sha256 "f52d2d7ef434ff8773f6ca075d4c06c55dc5b7b9403c4438b3d26dd969086178"
  end
  on_intel do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.35/crochet-0.1.35-macos-x86_64.tar.gz"
    sha256 "a3c6fb746ebf3f20d2055f8e2d0f71cd4b1a0034706b9c925300d697c101c10b"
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
