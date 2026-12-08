class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.56"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.56/frictionfit-0.1.56-macos-universal.tar.gz"
    sha256 "4235dbd9da6a6584929936b284542cc616e347eea18e73cff8b90b59cbac7cdf"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.56/frictionfit-0.1.56-linux-arm64.tar.gz"
      sha256 "2564ec96c214179c5430bd9d2abee64aad44e6e759e038fd691f87adeec85ebd"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.56/frictionfit-0.1.56-linux-x86_64.tar.gz"
      sha256 "fe93593d56315fbf72a18d1ea60f9efa47f1aace958e4a4301cc028e9b63f623"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
