class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.84"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.84/frictionfit-0.1.84-macos-universal.tar.gz"
    sha256 "3a2cb0a975f26cc31a607c4c9ce72bf5efaf64838b6826da2236aaa68d40099c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.84/frictionfit-0.1.84-linux-arm64.tar.gz"
      sha256 "269165d67fdf0b216b2691c501a02ccb33890812854206b0cdcd9f75d0c5ad5b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.84/frictionfit-0.1.84-linux-x86_64.tar.gz"
      sha256 "d432c3c65755f7d1854c5641bd2f712e8bfdaa0407a1073ec4b31bf275deda11"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
