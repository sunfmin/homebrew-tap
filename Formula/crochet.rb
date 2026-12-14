class Crochet < Formula
  desc "Compiles crochet patterns written as text, checks them and derives every chart"
  homepage "https://github.com/sunfmin/crochet"
  version "0.1.10"

  depends_on :macos
  depends_on "ffmpeg"

  on_arm do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.10/crochet-0.1.10-macos-arm64.tar.gz"
    sha256 "3d0d08cd49b299b0232e9195b29ccedc2bf1b57eef06a1757c975243067b7923"
  end
  on_intel do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.10/crochet-0.1.10-macos-x86_64.tar.gz"
    sha256 "44c751ac206534841129b8003a58635097da32089a7e2f9b195a8932c2077a2e"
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
