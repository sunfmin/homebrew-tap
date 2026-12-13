class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.91"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.91/graduate-0.1.91-macos-universal.tar.gz"
    sha256 "b52ad1a1bc1ba909ae1ab0d10a4b8372b1114f5b9166df7c97746160a44b4abc"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.91/graduate-0.1.91-linux-arm64.tar.gz"
      sha256 "e6cd8e326182da4c5391dc1510abc38f9ed734596b7bb573e4b3699f7648a0dc"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.91/graduate-0.1.91-linux-x86_64.tar.gz"
      sha256 "62fd960dacd63a1c84dba34b86cba99c251aec7e94d507113a92b4a7e145610b"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
