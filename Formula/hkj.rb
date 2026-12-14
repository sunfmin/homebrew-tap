class Hkj < Formula
  # audience: agent
  desc "Answers questions about a company's books from a Chanjet 好会计 backup"
  homepage "https://github.com/sunfmin/hkj"
  version "0.1.24"

  uses_from_macos "curl"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.24/hkj-0.1.24-macos-arm64.tar.gz"
      sha256 "c3ed5f239978c5ce24c888e0f1d104e0b1398618a809f5a9f0563ada50b0a0e8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.24/hkj-0.1.24-macos-x86_64.tar.gz"
      sha256 "c09db3bb0f8631997be22ee5b4466b0d34d474f88358fb1d9c5176c830ec4917"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.24/hkj-0.1.24-linux-arm64.tar.gz"
      sha256 "998e6df534d5c8aa3047f36985ab660f1a53cee57a70905f06671d184561253b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.24/hkj-0.1.24-linux-x86_64.tar.gz"
      sha256 "4697d1a332e263bf8c8c9f8a6bd68a59c1ef8a28358c3dbff397223e40eda406"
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
