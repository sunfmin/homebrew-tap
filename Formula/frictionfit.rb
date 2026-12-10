class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.65"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.65/frictionfit-0.1.65-macos-universal.tar.gz"
    sha256 "639b067d965cffb37c71adc3db4056387e273ad19e79d57fd631785d3ccd78d0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.65/frictionfit-0.1.65-linux-arm64.tar.gz"
      sha256 "3abd75bc8b9dae1a4977e14ea27877cbf09165c0aeb37de0e842f5dc25ba9577"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.65/frictionfit-0.1.65-linux-x86_64.tar.gz"
      sha256 "bf74c26f0ce76535bbeba343fc1cfb0519d581eb1efcf3625bc8ccd8659b4009"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
