class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.66"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.66/frictionfit-0.1.66-macos-universal.tar.gz"
    sha256 "df8dc7a3e8d99f4f45c1c21b68d8affd27e73ca82c47b49aa1422ce1462d3abb"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.66/frictionfit-0.1.66-linux-arm64.tar.gz"
      sha256 "2d7069e190d10b992030f3d4c45f762b38ebd0203dd26b049a72b07577d0c5eb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.66/frictionfit-0.1.66-linux-x86_64.tar.gz"
      sha256 "b471850bcccbb2673a2410c24a07772d2e65ae02db088a817903d05aab6f9e5c"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
