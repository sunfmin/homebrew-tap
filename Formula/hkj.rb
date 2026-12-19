class Hkj < Formula
  # audience: agent
  desc "Answers questions about a company's books from a Chanjet 好会计 backup"
  homepage "https://github.com/sunfmin/hkj"
  version "0.1.31"

  uses_from_macos "curl"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.31/hkj-0.1.31-macos-arm64.tar.gz"
      sha256 "9e2effd4c75de5e5218a65b47954ccb71f237b54dd6d82794625698454cabc0d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.31/hkj-0.1.31-macos-x86_64.tar.gz"
      sha256 "8fcafb2a219d1f42244624f7bc7828ebcbc08a4641ab38dedd432ccf246ceb9f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.31/hkj-0.1.31-linux-arm64.tar.gz"
      sha256 "2ed252ff3ffc7bdd619647b3d63d044132c6884619cdf0d3d433b01d288b5fff"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.31/hkj-0.1.31-linux-x86_64.tar.gz"
      sha256 "a5c97d28e6eb99948c3366b967578b271619b6bb2e00f85ed99d910863aef77e"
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
