class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.12"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.12/graduate-0.1.12-macos-universal.tar.gz"
    sha256 "e3e707e79e73a59b9a873113c965dcf12b0328de0ec1c8e002c6eddd75b7cd1a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.12/graduate-0.1.12-linux-arm64.tar.gz"
      sha256 "12e9396f37f35d7b4277082188136b58d1c6e5953a42346fec7c4b2d6f1d0d6d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.12/graduate-0.1.12-linux-x86_64.tar.gz"
      sha256 "5b85b7fce3bed62fe327bcbb85fc5c5a0f7c9618d1d7fe8adb116abb8bdc9d69"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
