class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.44"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.44/frictionfit-0.1.44-macos-universal.tar.gz"
    sha256 "6a14d3a39cb518eb7b4875910378c045ad231db1a0633f93cd94e3254a373442"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.44/frictionfit-0.1.44-linux-arm64.tar.gz"
      sha256 "92bb2d97450b8948956a882892b92219cda41b9ef55713d98caf12fdb4560afb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.44/frictionfit-0.1.44-linux-x86_64.tar.gz"
      sha256 "f15abdbea0674f7f3c1cb5c5cad2d68966ea16173b4d768f28f7af416b3604f9"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
