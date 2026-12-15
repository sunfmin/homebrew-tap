class Crochet < Formula
  # audience: agent
  desc "Compiles crochet patterns written as text, checks them and derives every chart"
  homepage "https://github.com/sunfmin/crochet"
  version "0.1.16"

  depends_on :macos
  depends_on "ffmpeg"

  on_arm do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.16/crochet-0.1.16-macos-arm64.tar.gz"
    sha256 "59cc4ddf401f79b4a23fc6b83180c305f22cb2fdcb022a739450c8d3cbc88178"
  end
  on_intel do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/crochet-v0.1.16/crochet-0.1.16-macos-x86_64.tar.gz"
    sha256 "bd4b594d9a87b9a68b9f7018047de82d2a0459960236377f7b066c887b84cbb1"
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
