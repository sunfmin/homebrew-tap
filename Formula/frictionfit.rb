class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.28"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.28/frictionfit-0.1.28-macos-universal.tar.gz"
    sha256 "d1024cae1cf77a08744670c0b180c42d892fb504558f8fac81967128f1710717"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.28/frictionfit-0.1.28-linux-arm64.tar.gz"
      sha256 "8dad0aacc963ff2beb135c97499578a32586c9b850e5fef4174648b276837b87"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.28/frictionfit-0.1.28-linux-x86_64.tar.gz"
      sha256 "514732ccdab8bfc3b859951fd4a8a096425b86cc060a00ba8ec5fe5fb9d4d542"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
