class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.76"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.76/hoist-0.1.76-macos-universal.tar.gz"
    sha256 "35c84c43b83587308a18041f6f316d0677892d3036ea6588181e3d8b4d7709d0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.76/hoist-0.1.76-linux-arm64.tar.gz"
      sha256 "eeae569f5ba47bbaacd0d4eed90a9ffa2738793cd5bdcf48941d4f1ca30b9503"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.76/hoist-0.1.76-linux-x86_64.tar.gz"
      sha256 "11f6afdf87da80b8911ad0406df882098f5dbb78f4cdf0901dc53ac4c4581d63"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
