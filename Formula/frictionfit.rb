class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.64"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.64/frictionfit-0.1.64-macos-universal.tar.gz"
    sha256 "60dbe04403ec71e884f934484bfa9385d16a7b0ae458f5be2ddf4b98f3feee89"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.64/frictionfit-0.1.64-linux-arm64.tar.gz"
      sha256 "7cc72e5e291c9e4824663cf79617e37bd4d4ad004a1595469c6843fec6c11764"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.64/frictionfit-0.1.64-linux-x86_64.tar.gz"
      sha256 "5585868a0c614a1962006026c5ccd9d581c38000695c13dba5c4bca825765873"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
