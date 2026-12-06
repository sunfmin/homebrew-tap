class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.21"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.21/hoist-0.1.21-macos-universal.tar.gz"
    sha256 "d4650fe8309058756f5cf3bf77af6f3af790c30d683fc144f35725602517ccbd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.21/hoist-0.1.21-linux-arm64.tar.gz"
      sha256 "5286934a6a924c5f94a648a5407359d935803dffa7c54d8515031fb0c51681f6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.21/hoist-0.1.21-linux-x86_64.tar.gz"
      sha256 "20d23f378484c5ecbf56b71c64223011e54654575bbc6a0fd50a9ec95b7e6e97"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
