class Hkj < Formula
  # audience: agent
  desc "Answers questions about a company's books from a Chanjet 好会计 backup"
  homepage "https://github.com/sunfmin/hkj"
  version "0.1.25"

  uses_from_macos "curl"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.25/hkj-0.1.25-macos-arm64.tar.gz"
      sha256 "edd8c46916bd603e5cab5301249eac10fbbc1f7d076b1603b5fd4139db247b2c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.25/hkj-0.1.25-macos-x86_64.tar.gz"
      sha256 "a6e7b4641b597bbd87fa3a6b3f68a52b44c1d17e6752e3285c8df598d39a236a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.25/hkj-0.1.25-linux-arm64.tar.gz"
      sha256 "dfa1a589b3bb04d3504261024ec57f3d477b4249d2c0692ce347667d57192a0c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.25/hkj-0.1.25-linux-x86_64.tar.gz"
      sha256 "1318820d7fd10ef99facb99951cfa8b5277230113d0214acdf7c1b834f83dea3"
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
