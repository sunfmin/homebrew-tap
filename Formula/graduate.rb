class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.89"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.89/graduate-0.1.89-macos-universal.tar.gz"
    sha256 "612118332b13e8ee38beea697acb7e250cbfe4635f202883cd2f741412aeb26a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.89/graduate-0.1.89-linux-arm64.tar.gz"
      sha256 "1e3414b3a5c80474baefb20273602388d7ac65555d748a762b54a6ae6a269c21"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.89/graduate-0.1.89-linux-x86_64.tar.gz"
      sha256 "ea00048ebd834ea85d60be56eab69e312d79c34076b839b10fdb29da2b32ecd6"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
