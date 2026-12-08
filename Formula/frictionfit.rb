class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.52"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.52/frictionfit-0.1.52-macos-universal.tar.gz"
    sha256 "574c969fcbc26377a8c649802e1d06a097a7d90fa06e4191973228260e4f6a86"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.52/frictionfit-0.1.52-linux-arm64.tar.gz"
      sha256 "452f7b141a2d8c6b3e68f53e5c1624c937afcd2b2eef92d9131e62af55cabc34"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.52/frictionfit-0.1.52-linux-x86_64.tar.gz"
      sha256 "23fe895fdfbd41f3d2bfbc70cf630755af9562b5bc6fa41877ff11c1aa116bf9"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
