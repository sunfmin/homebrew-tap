class Crochet < Formula
  # audience: agent
  # agent-when: Use when writing, checking or designing a crochet pattern (amigurumi in rounds, or rows), or drawing its symbol chart, its 3D shape, its written pattern in US, UK or Chinese terms, its tutorial page, video or photo, importing a written pattern, or opening one in the crochet app.
  desc "Compiles crochet patterns written as text, checks them and derives every chart"
  homepage "https://github.com/sunfmin/crochet"
  version "0.1.25"

  depends_on :macos
  depends_on "ffmpeg"

  on_arm do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.25/crochet-0.1.25-macos-arm64.tar.gz"
    sha256 "990780f3e9bb14f5b2ca4514fbf645575275b550cdc0a81a2aae5af392804758"
  end
  on_intel do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.25/crochet-0.1.25-macos-x86_64.tar.gz"
    sha256 "c29d1ec9ce37e10fd14641d63646a62534f3f39dac462304109b819933a9369a"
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
