class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.73"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.73/frictionfit-0.1.73-macos-universal.tar.gz"
    sha256 "7f5c69d6dd8472d3ca31c7bb0bc64c3a275a44419daa8a40d2518d2c7f2563ed"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.73/frictionfit-0.1.73-linux-arm64.tar.gz"
      sha256 "cfe8345bf6c6c4a6a64fd07d403b3c6cc3e425845a9bdbe00c3387210654a6a5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.73/frictionfit-0.1.73-linux-x86_64.tar.gz"
      sha256 "aa88c73189a55cec0b3832cdb36c149361d5412f259dc2619155afe720387b10"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
