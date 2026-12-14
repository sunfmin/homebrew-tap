class Hkj < Formula
  # audience: agent
  desc "Answers questions about a company's books from a Chanjet 好会计 backup"
  homepage "https://github.com/sunfmin/hkj"
  version "0.1.26"

  uses_from_macos "curl"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.26/hkj-0.1.26-macos-arm64.tar.gz"
      sha256 "012623215114e0fbbcf9dfa633d69650d3d751e30c654a9890a1e9b7e18a56bb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.26/hkj-0.1.26-macos-x86_64.tar.gz"
      sha256 "ccb7297995bca3c088fe78539bc226a744ea9db618e731e98301e84273741a10"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.26/hkj-0.1.26-linux-arm64.tar.gz"
      sha256 "50dafc184b60bd4400d15faa3d36b31c41ca6fad80f6caae9ee54aaa11c34ca7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.26/hkj-0.1.26-linux-x86_64.tar.gz"
      sha256 "075e622161fdf7fc156b9924161283769af6bf57eb2e966dd5196f922ec345dc"
    end
  end

  def install
    bin.install "hkj"
  end

  def caveats
    <<~EOS
      hkj loads books into a MySQL server through the `mysql` client, and
      installs neither. For a server on this machine, with its client:
        brew install mysql && brew services start mysql
      Then run `hkj doctor`.
    EOS
  end

  test do
    assert_equal "hkj #{version}", shell_output("#{bin}/hkj --version").strip
  end
end
