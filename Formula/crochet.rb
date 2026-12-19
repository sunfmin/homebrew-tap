class Crochet < Formula
  # audience: agent
  # agent-when: Use when writing, checking or designing a crochet pattern (amigurumi in rounds, or rows), or drawing its symbol chart, its 3D shape, its written pattern in US, UK or Chinese terms, its tutorial page, video or photo, importing a written pattern, or opening one in the crochet app.
  desc "Compiles crochet patterns written as text, checks them and derives every chart"
  homepage "https://github.com/sunfmin/crochet"
  version "0.1.27"

  depends_on :macos
  depends_on "ffmpeg"

  on_arm do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.27/crochet-0.1.27-macos-arm64.tar.gz"
    sha256 "1e783b41fe1dfd93d2f4ec1c334e803d94bad6f58fe7f693c7b9547b4b369df8"
  end
  on_intel do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.27/crochet-0.1.27-macos-x86_64.tar.gz"
    sha256 "0c87e04ebaeae48f310ec9057e4ca82ab9113637464461a37de7120f0ff59c5b"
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
