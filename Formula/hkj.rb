class Hkj < Formula
  # audience: agent
  desc "Answers questions about a company's books from a Chanjet 好会计 backup"
  homepage "https://github.com/sunfmin/hkj"
  version "0.1.29"

  uses_from_macos "curl"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.29/hkj-0.1.29-macos-arm64.tar.gz"
      sha256 "6a13a3d905e8c2ec989133b227eebd3954ee5bc11fde0e3ccfc698b8d86d3b07"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.29/hkj-0.1.29-macos-x86_64.tar.gz"
      sha256 "67be61ae49f61334448795af8d2221312fd42d7168d935c041aabaa259d1a88a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.29/hkj-0.1.29-linux-arm64.tar.gz"
      sha256 "eb3f937013571acc947285b72ff92385b7ac6d8a347ff9532b0a03c17dc8590a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.29/hkj-0.1.29-linux-x86_64.tar.gz"
      sha256 "b8143e70810af339abafd42c1bf3b01312675eddab59ade57da41e73ea9820e1"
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
