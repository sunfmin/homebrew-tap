class Crochet < Formula
  # audience: agent
  desc "Compiles crochet patterns written as text, checks them and derives every chart"
  homepage "https://github.com/sunfmin/crochet"
  version "0.1.18"

  depends_on :macos
  depends_on "ffmpeg"

  on_arm do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.18/crochet-0.1.18-macos-arm64.tar.gz"
    sha256 "dc0cbf8f083aa807667ef6c9975fd3aa43babe7c6d6a628f29f7c92df57c3217"
  end
  on_intel do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.18/crochet-0.1.18-macos-x86_64.tar.gz"
    sha256 "b0ac5d802d60cde48410212d66ebfedbabccfc8caa79102d3d582f3d4cfaaa49"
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
