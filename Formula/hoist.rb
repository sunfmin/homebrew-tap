class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.2"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.2/hoist-0.1.2-macos-universal.tar.gz"
    sha256 "2adb77953bc63e5008b0cfb1ea4b1895e69721f88f787d380db4304e8381af52"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.2/hoist-0.1.2-linux-arm64.tar.gz"
      sha256 "632552cd1b01b833b96d4b1dcd3252e8bb8b1fd81be4cf874cb7b282f0757e53"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.2/hoist-0.1.2-linux-x86_64.tar.gz"
      sha256 "f80f9bfdcab8bfe9e71eb1851ca24b5e8b90656dbaa9da32aad564df68776824"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
