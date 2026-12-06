class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.25"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.25/frictionfit-0.1.25-macos-universal.tar.gz"
    sha256 "429dc00ebd3b7f832d4c38b888711ad2303283bc611faaa647e642303af5c548"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.25/frictionfit-0.1.25-linux-arm64.tar.gz"
      sha256 "1b208d476fa6f18e7949c338eda4d0d6c4298a38dfaaede95519aca7cef2b2fb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.25/frictionfit-0.1.25-linux-x86_64.tar.gz"
      sha256 "07b7ee20caf090d01a8450d714c98f0086eb08cd1a4d39008d638b6031a09c09"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
