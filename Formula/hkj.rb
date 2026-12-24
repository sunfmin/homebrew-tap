class Hkj < Formula
  # audience: agent
  desc "Answers questions about a company's books from a Chanjet 好会计 backup"
  homepage "https://github.com/sunfmin/hkj"
  version "0.1.34"

  uses_from_macos "curl"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.34/hkj-0.1.34-macos-arm64.tar.gz"
      sha256 "7ded07b2d7114d66895e6c7a272237e475abeb0b09f5f30d01b462852b49c855"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.34/hkj-0.1.34-macos-x86_64.tar.gz"
      sha256 "c38361fba10c003a5c657fbe7ddcecda7ba2c5d078943a111bb4a6de47599c58"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.34/hkj-0.1.34-linux-arm64.tar.gz"
      sha256 "10affc37b66d25fc62febed37caf890b0861b766593aefc0cf87a65593c30ade"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.34/hkj-0.1.34-linux-x86_64.tar.gz"
      sha256 "53bd0a959f40106fd973e2f9effacf1125f42e95f1904b2ac471ff61b7d248c9"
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
