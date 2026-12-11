class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.83"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.83/hoist-0.1.83-macos-universal.tar.gz"
    sha256 "8b287005cd69bb5f4e9a8d1500e3cecc32ab5a767685ec1ca53843ee5571973d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.83/hoist-0.1.83-linux-arm64.tar.gz"
      sha256 "68962962ebec5b49af8297a813d65ec9cd710ddb41518565391a66d85ebe90af"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.83/hoist-0.1.83-linux-x86_64.tar.gz"
      sha256 "66176b19226a8bdc92470f123c1e020a2ec60425ca59852712a8b74d61e4b735"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
