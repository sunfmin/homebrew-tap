class Hkj < Formula
  # audience: agent
  desc "Answers questions about a company's books from a Chanjet 好会计 backup"
  homepage "https://github.com/sunfmin/hkj"
  version "0.1.32"

  uses_from_macos "curl"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.32/hkj-0.1.32-macos-arm64.tar.gz"
      sha256 "4e61088efeea10a5206fce13a8d13ec94589f7057abbf81234504446ad1843a7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.32/hkj-0.1.32-macos-x86_64.tar.gz"
      sha256 "0017e4acfd3d8cce267f2ba591a28e98df97b7357f8e74ce6e660da03cc357b9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.32/hkj-0.1.32-linux-arm64.tar.gz"
      sha256 "88f8b93d10ca6b79321ce7d691c9fef466ff77d8cefb29292f1964ff4670ab4b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.32/hkj-0.1.32-linux-x86_64.tar.gz"
      sha256 "6139a6f5b82b5e3d73ed8a019558d825bfd3613d364944e7b0052f518cc08b16"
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
