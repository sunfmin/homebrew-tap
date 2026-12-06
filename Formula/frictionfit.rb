class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.29"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.29/frictionfit-0.1.29-macos-universal.tar.gz"
    sha256 "6c8c34077367df01e755a2dd88b3c67bc9110e0b8706f2d62a35a2aa64d3eda2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.29/frictionfit-0.1.29-linux-arm64.tar.gz"
      sha256 "b8665b42f14c574b83f61992be568fa3039f75b8402c3b11596cf0b901f791eb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.29/frictionfit-0.1.29-linux-x86_64.tar.gz"
      sha256 "d8917a68e35337d3913d27d42e666d38d9346607ca7d77f62c64774c68794381"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
