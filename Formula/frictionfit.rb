class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.27"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.27/frictionfit-0.1.27-macos-universal.tar.gz"
    sha256 "037e34e82abbf95f44ac72ae517c5b5fb9c9be31ac5c77a4eeec65e8373fc684"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.27/frictionfit-0.1.27-linux-arm64.tar.gz"
      sha256 "8f4466ca443c4e4eb297bb8f1a91e7c90efcfe852666c23fb793294093b2e36e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.27/frictionfit-0.1.27-linux-x86_64.tar.gz"
      sha256 "286228555599241cb9d6651e9838f39e0fc00dbe12440cdb4aeb2b486f71f896"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
