class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.37"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.37/graduate-0.1.37-macos-universal.tar.gz"
    sha256 "b4051f42dc18eab9ebe72b0342d61e9aeca953e2c84aa1f1c48e493c68c3141e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.37/graduate-0.1.37-linux-arm64.tar.gz"
      sha256 "04c700f2031cd69c9ec0de2af648eea896005d1c6cf5cc63cb3f590eb12b850f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.37/graduate-0.1.37-linux-x86_64.tar.gz"
      sha256 "332dcc671a36affc86d2f7824fe45c5743071e328853ca50d0ebb004a4c0da41"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
