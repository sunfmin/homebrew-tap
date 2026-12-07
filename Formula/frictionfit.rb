class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.45"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.45/frictionfit-0.1.45-macos-universal.tar.gz"
    sha256 "3ddfc7b24129ebd1974a384fe3ef5e20172a782c6b761050192a5b78f42dcc26"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.45/frictionfit-0.1.45-linux-arm64.tar.gz"
      sha256 "dfe9475ff7a2e6d3df3ea0f59c87fd1d86f19f11a77c10882f12e2fa0781e411"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.45/frictionfit-0.1.45-linux-x86_64.tar.gz"
      sha256 "45a932f07c718e4e3c07bd7fc2e9a07a95d7ac3a8f192ff00f2cd86fadccd197"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
