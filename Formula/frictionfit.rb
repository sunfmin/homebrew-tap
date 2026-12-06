class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.24"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.24/frictionfit-0.1.24-macos-universal.tar.gz"
    sha256 "b5618b146e5324cd74158318e1ca104ac90d053aa3354e97dcf3ed2c77ab4049"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.24/frictionfit-0.1.24-linux-arm64.tar.gz"
      sha256 "ccecc95b88c6ef6d5994338d64bd0b30e75bc2a1b2c1ad0838aca651a6d86d4b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.24/frictionfit-0.1.24-linux-x86_64.tar.gz"
      sha256 "69f0d6e24794162ab3fcebc5731177996ebddf13affc2f744e9dfc8a53b81ae5"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
