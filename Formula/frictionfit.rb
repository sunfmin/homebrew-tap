class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.37"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.37/frictionfit-0.1.37-macos-universal.tar.gz"
    sha256 "a066d22ab46f937a2e97acf809cd789b04beed2c7b984ea7d23fb43d574a973e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.37/frictionfit-0.1.37-linux-arm64.tar.gz"
      sha256 "0fafe6019a2729b3f2c7d134e8edfaaee181a8d7e8bf37271419a7049286e099"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.37/frictionfit-0.1.37-linux-x86_64.tar.gz"
      sha256 "68a4f77a1a03d6a3316c3ad3ef59e421e866c8d16592e38f8f2e566d4a6ae46c"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
