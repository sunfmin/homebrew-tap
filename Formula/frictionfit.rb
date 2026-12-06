class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.21"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.21/frictionfit-0.1.21-macos-universal.tar.gz"
    sha256 "d5db6b177997c1ad25a73e5400bfcaff2a6b22dc4bf47ebde1b2f96b7d3d2695"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.21/frictionfit-0.1.21-linux-arm64.tar.gz"
      sha256 "e7e58922729071a7ea7f924d306228b34e8a9c05b13da61e0e2294e65e560d71"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.21/frictionfit-0.1.21-linux-x86_64.tar.gz"
      sha256 "7d9146ae8892033dd62db3ce269ff9afd07afac58033c90c7e0e88f75836ddee"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
