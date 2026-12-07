class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.47"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.47/frictionfit-0.1.47-macos-universal.tar.gz"
    sha256 "61c2fe57ba7e3568b99e32b6814601dfc5b7d3c2900878cfeae07345c2659c01"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.47/frictionfit-0.1.47-linux-arm64.tar.gz"
      sha256 "4c098d546184b3cdc8bd39af447d82b17aa49fd29a32b483cb44038f0442adaf"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.47/frictionfit-0.1.47-linux-x86_64.tar.gz"
      sha256 "afd88c201cb49afa74f074a4aa2b4c10bba8b710295194e0b531955724b6a7a5"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
