class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.5"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.5/frictionfit-0.1.5-macos-universal.tar.gz"
    sha256 "d332884809accbdddb1ffdafbb83e97f723eed4cb18437853403a249467ead61"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.5/frictionfit-0.1.5-linux-arm64.tar.gz"
      sha256 "94a5b5bb2ac96ae8db3f9ba39030a6a45f70c7ba1cf5137c90a58f0072162bc6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.5/frictionfit-0.1.5-linux-x86_64.tar.gz"
      sha256 "4a54de70ab68efa6a8c304c5534b4e0e443c961193aea50d9de4bb43d2e79cdc"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
