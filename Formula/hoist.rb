class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.75"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.75/hoist-0.1.75-macos-universal.tar.gz"
    sha256 "af6205d6264d08f17cd47cd616e38d3b5585aba22a5bfb4b1765488b80b206ab"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.75/hoist-0.1.75-linux-arm64.tar.gz"
      sha256 "70950d0b3626fc32874df87cfd3b0a3a2e6830976c76bb78e48b7c600477c8df"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.75/hoist-0.1.75-linux-x86_64.tar.gz"
      sha256 "da3e7dbe30ceb4fb86a0be6365cd69568c77781e085067368ee698835f3306b4"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
