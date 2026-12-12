class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.87"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.87/frictionfit-0.1.87-macos-universal.tar.gz"
    sha256 "a27209129bfb8d295c7e1610f5c69bb30a002d0705ebdf84b78c9de2fa8256c6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.87/frictionfit-0.1.87-linux-arm64.tar.gz"
      sha256 "3fc1f905e79e3d8f953e700c84321bff22cf5ceb58609bdc9e0d265a1a618c95"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.87/frictionfit-0.1.87-linux-x86_64.tar.gz"
      sha256 "d165df8fd1b6b01d9a3dcec9d962e910d3b0cc464adf005cc05782d2bbb8edcc"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
