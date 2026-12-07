class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.33"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.33/frictionfit-0.1.33-macos-universal.tar.gz"
    sha256 "ad2d8de53a7aecae3ebc6a26ea233330fbb0685ce1b8c6011af78bb2932e796d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.33/frictionfit-0.1.33-linux-arm64.tar.gz"
      sha256 "13edef897acf856bd3550f2fe232a1d7a762444df47da3bb813c32a32414a99a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.33/frictionfit-0.1.33-linux-x86_64.tar.gz"
      sha256 "a53176357417e234dd0e05b8a53f169cb5ddda5bb2649e31fdec3e707141c7e3"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
