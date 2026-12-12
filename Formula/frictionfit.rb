class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.78"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.78/frictionfit-0.1.78-macos-universal.tar.gz"
    sha256 "22fee1bead5f20a9600c2085ba397ef6758dd0a7bbb4055f5df627107985cbf6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.78/frictionfit-0.1.78-linux-arm64.tar.gz"
      sha256 "1f583d6a31b64e0f2896662302039253c6ff19452c7da23314ab5ba027fbbe7b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.78/frictionfit-0.1.78-linux-x86_64.tar.gz"
      sha256 "8d0c0c2b175c708794b54ff25acb6bf2bead0150f2ebeed75daa3eb180a05c6c"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
