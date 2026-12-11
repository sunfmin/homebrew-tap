class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.74"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.74/frictionfit-0.1.74-macos-universal.tar.gz"
    sha256 "c86847fe477a2d75569e73fba02f77c8ba7c864938cfa9a00e83fb1aa0b62fcd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.74/frictionfit-0.1.74-linux-arm64.tar.gz"
      sha256 "9b04efdee30cab6335349cff18b53b986de104b03df8bcbc10d49bcad394f4ca"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.74/frictionfit-0.1.74-linux-x86_64.tar.gz"
      sha256 "8d9ce6d6baef267b3240453eb273b1d72fe8d7ed970bf9eb3000d0cef5e36089"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
