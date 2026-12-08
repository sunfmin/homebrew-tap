class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.55"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.55/frictionfit-0.1.55-macos-universal.tar.gz"
    sha256 "aed6bc8fd3bebb6041b6fbe0cc76f145aabb457d16e88f3a38953c368a14a0dc"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.55/frictionfit-0.1.55-linux-arm64.tar.gz"
      sha256 "99c6fd0bde68d3b3c8c557328938a8026663282653378c3693c7d0988cc3b19e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.55/frictionfit-0.1.55-linux-x86_64.tar.gz"
      sha256 "43fe59dc739d6928c69dbc292577f4429f7fd76b9791b293d91c291401de7555"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
