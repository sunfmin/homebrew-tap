class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.83"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.83/graduate-0.1.83-macos-universal.tar.gz"
    sha256 "652c2fb9aaa3b8edc4b7d4b48f1637797613adb0115f312605131760ae9d915f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.83/graduate-0.1.83-linux-arm64.tar.gz"
      sha256 "3ead1905b76391628d8b3f13e5c6956eae78b53a874585a219e93be6666b2d9a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.83/graduate-0.1.83-linux-x86_64.tar.gz"
      sha256 "867574f124f25dbfc860cf38f5e5e118ef1510a46a28e2271506bff3ac39c6f6"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
