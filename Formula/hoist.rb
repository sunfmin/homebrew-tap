class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.84"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.84/hoist-0.1.84-macos-universal.tar.gz"
    sha256 "8eeae91592d6ea2f5b6a9ecf1479e5571c2acfd373f5fc522a85f62b4e47e334"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.84/hoist-0.1.84-linux-arm64.tar.gz"
      sha256 "7304a108e6c7e84077ace2864f01cbfd08f30caca54df781bccf1e91cebd2b1a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.84/hoist-0.1.84-linux-x86_64.tar.gz"
      sha256 "2d394c2de3e9cb942ef719f7e2fb149e4e9f2137ca7268b870f52f74fa2eeeaa"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
