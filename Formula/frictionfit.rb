class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.61"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.61/frictionfit-0.1.61-macos-universal.tar.gz"
    sha256 "913228e4143e99f5461a7934f18089a0603e0d463931859bf7386f7e11211c1b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.61/frictionfit-0.1.61-linux-arm64.tar.gz"
      sha256 "d46bc3642a3cb09a004bb32632f2ae5a39bf9a7aecd2edf58a810265927373f0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.61/frictionfit-0.1.61-linux-x86_64.tar.gz"
      sha256 "3956d82f0602ef2f7f4b771bd13b90142b76c18b07d6d7ef4e7686a9e7dcfb76"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
