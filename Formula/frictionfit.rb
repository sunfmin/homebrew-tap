class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.36"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.36/frictionfit-0.1.36-macos-universal.tar.gz"
    sha256 "c20ba258275b3e0cb87c0206f9e81c0736530f98a648f45020029bdf5afcc677"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.36/frictionfit-0.1.36-linux-arm64.tar.gz"
      sha256 "9ebbe3dfafc73758a56b51d6dc8bbc04b438750558d6cb72fc4f097bfced511c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.36/frictionfit-0.1.36-linux-x86_64.tar.gz"
      sha256 "8198274ecbf6986330e64c42d6483d89e1157b7190b6879d35fe01aac2d7718c"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
