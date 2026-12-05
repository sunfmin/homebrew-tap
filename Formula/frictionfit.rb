class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.3"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.3/frictionfit-0.1.3-macos-universal.tar.gz"
    sha256 "923250373fc98e8099a68587505d59b4f0840abf77e82be422de0af3bf04e2b7"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.3/frictionfit-0.1.3-linux-arm64.tar.gz"
      sha256 "20b48abb3fd29af3ac828243cbea86fa55447948f4f682af1ab1419ce4e11697"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.3/frictionfit-0.1.3-linux-x86_64.tar.gz"
      sha256 "217910ef0d2f8a62c470674c24c695c97d563bc53c8751bf36f7de5240d458ba"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
