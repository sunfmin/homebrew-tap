class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.88"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.88/frictionfit-0.1.88-macos-universal.tar.gz"
    sha256 "faa6e15deda2860be676f99912d5e4eb5e820fa3daa59e77170085107b94a470"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.88/frictionfit-0.1.88-linux-arm64.tar.gz"
      sha256 "f9b107bb4d80de92ab214fdf8f5ce04410ceff38e535f6671fc66766c953d86d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.88/frictionfit-0.1.88-linux-x86_64.tar.gz"
      sha256 "7808b7e5b19f95c672c38a081795ac9f4a2aea955fd6969dcf3869a956e542ac"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
