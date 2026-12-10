class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.73"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.73/hoist-0.1.73-macos-universal.tar.gz"
    sha256 "c008cc4f54abfdb67e1fa701c678aac816449c9ffe85a70bef9d496fb2a3f36c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.73/hoist-0.1.73-linux-arm64.tar.gz"
      sha256 "416589e5acb56fd0789eacc7bc15f6145766de6b5ff85617f25b02b69f88fdf9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.73/hoist-0.1.73-linux-x86_64.tar.gz"
      sha256 "1bceacc8b85c1f18366e737b9f74c869b618c7bbbae3b25c135a1a9ff4ed9de1"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
