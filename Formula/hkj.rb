class Hkj < Formula
  # audience: agent
  desc "Answers questions about a company's books from a Chanjet 好会计 backup"
  homepage "https://github.com/sunfmin/hkj"
  version "0.1.28"

  uses_from_macos "curl"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.28/hkj-0.1.28-macos-arm64.tar.gz"
      sha256 "18135ebeee259e4010443b0c69e9429f18db485db953ffa489e6bbc02fb62d0e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.28/hkj-0.1.28-macos-x86_64.tar.gz"
      sha256 "f385ab7acc7d8a0b695cb9e0e106bc73955760667f5d0ccc762576040d529fc5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.28/hkj-0.1.28-linux-arm64.tar.gz"
      sha256 "f87aac706894a1ecb0fb0199a1ea00666d9c46257820dd8c920d70d8e3cc5118"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.28/hkj-0.1.28-linux-x86_64.tar.gz"
      sha256 "4f66cc75c3160521797d3c63ede2b13b5b7eeabe72cc2b5de7214f354b03c4d9"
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
