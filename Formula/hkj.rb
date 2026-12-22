class Hkj < Formula
  # audience: agent
  desc "Answers questions about a company's books from a Chanjet 好会计 backup"
  homepage "https://github.com/sunfmin/hkj"
  version "0.1.33"

  uses_from_macos "curl"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.33/hkj-0.1.33-macos-arm64.tar.gz"
      sha256 "1d3380db0f38138ece1b4b12448bc7a6aa10d14bad281a9a011b4f11bf8da4bf"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.33/hkj-0.1.33-macos-x86_64.tar.gz"
      sha256 "666810b9230129b7f38dbf66505540b86d97e5cd63384e6608c9a285b152b316"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.33/hkj-0.1.33-linux-arm64.tar.gz"
      sha256 "ee8ae30a46f631f9942fd12a53e26fe823a7e0949e1730fe8e2cbc9053f86f50"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.33/hkj-0.1.33-linux-x86_64.tar.gz"
      sha256 "cb02f3fce2dad5d0fa4a11bf89638cd73032443911f0fe845dd2ebaea12d4944"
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
