class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.70"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.70/frictionfit-0.1.70-macos-universal.tar.gz"
    sha256 "66e8b84dfc21a1c24f4b8b9a6b99cceeb68724925833e1829d5af24578ee0e4b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.70/frictionfit-0.1.70-linux-arm64.tar.gz"
      sha256 "0e860249104a10a70e53e991f95558900ade63db4a8e77728b5b721d5bfd48bc"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.70/frictionfit-0.1.70-linux-x86_64.tar.gz"
      sha256 "917bdb343f675a34282aca0546c06bd5f369b557d16868ca3f912ac809e3b2bb"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
