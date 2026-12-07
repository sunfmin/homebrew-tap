class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.41"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.41/frictionfit-0.1.41-macos-universal.tar.gz"
    sha256 "d7d5d1a9eb3a8dc87f0e43b7a1420a0e3c1f1d9b3e86369957f21db9707d5abb"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.41/frictionfit-0.1.41-linux-arm64.tar.gz"
      sha256 "b335f537895f9a6bba4f92953b26dc0b0d41fefb77a06a3a5f5f4a5f53ae6aa0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.41/frictionfit-0.1.41-linux-x86_64.tar.gz"
      sha256 "12fd0cdded617488f584ca34051c71bb087ae14f17c17eba7e951c9084b0003d"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
