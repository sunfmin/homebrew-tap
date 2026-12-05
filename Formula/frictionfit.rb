class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.10"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.10/frictionfit-0.1.10-macos-universal.tar.gz"
    sha256 "1a1daa9e85890b2ad56297f1962996b3a35891f88e5560ff4085415cdb6262a5"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.10/frictionfit-0.1.10-linux-arm64.tar.gz"
      sha256 "f3e3d6547a0e5711cf89a4a16ecca32c4127d1c83b44c62ff7497a2ded874b6c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.10/frictionfit-0.1.10-linux-x86_64.tar.gz"
      sha256 "7d4b168ddd56c366d1f7479b6479548d0fafa241e6f0d63487b981054707fcf4"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
