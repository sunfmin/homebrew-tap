class Crochet < Formula
  # audience: agent
  # agent-when: Use when writing, checking or designing a crochet pattern (amigurumi in rounds, or rows), or drawing its symbol chart, its 3D shape, its written pattern in US, UK or Chinese terms, its tutorial page, video or photo, importing a written pattern, or opening one in the crochet app.
  desc "Compiles crochet patterns written as text, checks them and derives every chart"
  homepage "https://github.com/sunfmin/crochet"
  version "0.1.31"

  depends_on :macos
  depends_on "ffmpeg"

  on_arm do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.31/crochet-0.1.31-macos-arm64.tar.gz"
    sha256 "4e9a81457d91923a5e6751a1216c1a1f3c4fb0cb1837ef4a409aa08172f67c20"
  end
  on_intel do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.31/crochet-0.1.31-macos-x86_64.tar.gz"
    sha256 "3044802ea3c3965f34114fd6500b37d3f0590f8a763a3d7ca305ba770c3d0450"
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
