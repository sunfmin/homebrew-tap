# audience: agent
class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  version "0.1.57"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.57/truefit-0.1.57-macos-universal.tar.gz"
    sha256 "c4b3649729e01dcdb6b3786ddf0c75677a8f9a69ddc610a09b355ca6ad8a88ff"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.57/truefit-0.1.57-linux-arm64.tar.gz"
      sha256 "eb89cfeb99d8d0323c9b1ddb270523b8ba7e47f23ec2941426ae14e759a8e85c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.57/truefit-0.1.57-linux-x86_64.tar.gz"
      sha256 "7244c3934d7d7928592c17218cc29f4366c979bc88fb1804b142f0d237b3e12f"
    end
  end

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
