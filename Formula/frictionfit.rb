class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.48"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.48/frictionfit-0.1.48-macos-universal.tar.gz"
    sha256 "00d093889109cd92a72afccd0ae89def191db0e2523427ad0c28ae73054eb5b2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.48/frictionfit-0.1.48-linux-arm64.tar.gz"
      sha256 "77d85d0980618e2f47d1e4a177656bdb05f4f949637f48522861733ce66a5a18"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.48/frictionfit-0.1.48-linux-x86_64.tar.gz"
      sha256 "3c0ebf50e100ef4d563ae10d55177600ff272f943fbea24573ed733055c95701"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
