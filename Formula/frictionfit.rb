class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.92"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.92/frictionfit-0.1.92-macos-universal.tar.gz"
    sha256 "bcdb1294beb765e09f7c7f71c919333437c982ee5d4d2afd9426346e8fbfe37e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.92/frictionfit-0.1.92-linux-arm64.tar.gz"
      sha256 "a9106f29c4078ea5004ad39a8dfdad172b3809c1cbc1691f5f596da03dccddb6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.92/frictionfit-0.1.92-linux-x86_64.tar.gz"
      sha256 "6a85547f0f05c0a9190be70882e0397513b381003301bca550974fb2d7dd297b"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
