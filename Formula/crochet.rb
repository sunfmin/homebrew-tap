class Crochet < Formula
  # audience: agent
  desc "Compiles crochet patterns written as text, checks them and derives every chart"
  homepage "https://github.com/sunfmin/crochet"
  version "0.1.12"

  depends_on :macos
  depends_on "ffmpeg"

  on_arm do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.12/crochet-0.1.12-macos-arm64.tar.gz"
    sha256 "cc0bcc7babf445408b81cb29d5c9a08f6db310f5428e4311071532c3e59e9f6a"
  end
  on_intel do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.12/crochet-0.1.12-macos-x86_64.tar.gz"
    sha256 "72ca2bba0112d3a84979378eef9b7d719f15bf55ff38ca1ea0ea29257ff2f27f"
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
