class Hkj < Formula
  # audience: agent
  desc "Answers questions about a company's books from a Chanjet 好会计 backup"
  homepage "https://github.com/sunfmin/hkj"
  version "0.1.27"

  uses_from_macos "curl"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.27/hkj-0.1.27-macos-arm64.tar.gz"
      sha256 "e5fc0d2b691f70d771ffd5951730d2b90afbcc0012b7671e22826b1e08f550d4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.27/hkj-0.1.27-macos-x86_64.tar.gz"
      sha256 "fa91ef75e9403bc6d7d1cc192ffb05d5515457a3c859db5b9b7136552a2ca07a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.27/hkj-0.1.27-linux-arm64.tar.gz"
      sha256 "7b0e423254655388eef1c6f61f933d87e06da04972a1961de499e43636edb39b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.27/hkj-0.1.27-linux-x86_64.tar.gz"
      sha256 "8989624bfbca89254e855624c838bf0118c3e1e4b997b27045a3498937d5bc34"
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
