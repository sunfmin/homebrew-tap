class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.49"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.49/frictionfit-0.1.49-macos-universal.tar.gz"
    sha256 "f9d0ca1e766624d4f0a4b628f79911bfab0ffdfb569f6709a465fa770242cbf3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.49/frictionfit-0.1.49-linux-arm64.tar.gz"
      sha256 "578f977b12882d29001322b960876ca8721a9b5379abf6aa82be569a7c5797bf"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.49/frictionfit-0.1.49-linux-x86_64.tar.gz"
      sha256 "dd790b0e24229c3c522995c0420baa1097e1b3059c884190b7aa356c6e09a56a"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
