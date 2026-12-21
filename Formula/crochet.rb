class Crochet < Formula
  # audience: agent
  # agent-when: Use when writing, checking or designing a crochet pattern (amigurumi in rounds, or rows), or drawing its symbol chart, its 3D shape, its written pattern in US, UK or Chinese terms, its tutorial page, video or photo, importing a written pattern, or opening one in the crochet app.
  desc "Compiles crochet patterns written as text, checks them and derives every chart"
  homepage "https://github.com/sunfmin/crochet"
  version "0.1.29"

  depends_on :macos
  depends_on "ffmpeg"

  on_arm do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.29/crochet-0.1.29-macos-arm64.tar.gz"
    sha256 "c8679eb8eb3114b1456738b7f8b1d90e61e02af2069b0a1852bf6cc0a7aa04a5"
  end
  on_intel do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.29/crochet-0.1.29-macos-x86_64.tar.gz"
    sha256 "9278b9543eeb3c2a8d9393e922b78dbda5c133730c5055c8ec5113a6cce5a2df"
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
