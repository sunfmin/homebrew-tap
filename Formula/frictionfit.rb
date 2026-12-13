class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.91"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.91/frictionfit-0.1.91-macos-universal.tar.gz"
    sha256 "b039b8718cef57339481bda6004a41149706b2e23cbd39b3bf0398283aafab3a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.91/frictionfit-0.1.91-linux-arm64.tar.gz"
      sha256 "be94d42f17032cb92dd76f0c6584971f57d95a969603a6af6a5e194f3f662ce9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.91/frictionfit-0.1.91-linux-x86_64.tar.gz"
      sha256 "90b363696b34b6bc43d63551cfd7a41993166d0f25b42e9de3acb50cb00dc7c9"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
