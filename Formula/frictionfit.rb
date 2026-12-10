class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.67"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.67/frictionfit-0.1.67-macos-universal.tar.gz"
    sha256 "2ee6fce96380a3b67a8d087a487e01740d3ac8ee87947f65b218f08d1a3371c7"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.67/frictionfit-0.1.67-linux-arm64.tar.gz"
      sha256 "a8f0592cb112b16849d78dc207e84aa86548e9aa37669048744c90617faa5e56"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.67/frictionfit-0.1.67-linux-x86_64.tar.gz"
      sha256 "f3e1057bca52641b6d7a5dbf91a0a09333d0a76bd99c2822e76723a755397976"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
