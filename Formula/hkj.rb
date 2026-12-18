class Hkj < Formula
  # audience: agent
  desc "Answers questions about a company's books from a Chanjet 好会计 backup"
  homepage "https://github.com/sunfmin/hkj"
  version "0.1.30"

  uses_from_macos "curl"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.30/hkj-0.1.30-macos-arm64.tar.gz"
      sha256 "dea76b56e2053c3f80c45018ca7e062ba118b9024d260fa0e6b6838245746b4f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.30/hkj-0.1.30-macos-x86_64.tar.gz"
      sha256 "d2010cc1132ba3b08c43acbf47334a5dc2b29f792cd7932c06a8badcf77a151a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.30/hkj-0.1.30-linux-arm64.tar.gz"
      sha256 "0cb71645b014cc3f3af5f860b91fa44db7c75d32a765ee4645b7fd9ba73686cc"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.30/hkj-0.1.30-linux-x86_64.tar.gz"
      sha256 "cf5e0972ff7273609c337ddc18a517310c6d8a140802c9b82d104b108082afb8"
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
