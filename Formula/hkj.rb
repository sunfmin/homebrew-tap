class Hkj < Formula
  # audience: agent
  desc "Answers questions about a company's books from a Chanjet 好会计 backup"
  homepage "https://github.com/sunfmin/hkj"
  version "0.1.35"

  uses_from_macos "curl"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.35/hkj-0.1.35-macos-arm64.tar.gz"
      sha256 "0566c6a29dc2d53fc65d27f2ddb069c35206ef64ef3f81c101d473d39413fb0d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.35/hkj-0.1.35-macos-x86_64.tar.gz"
      sha256 "cf837e5cfb5e2ad00085ba1564dc0b951b931be840e2f3c6cae1b71dd9537ba5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.35/hkj-0.1.35-linux-arm64.tar.gz"
      sha256 "08027921265ef25601ede7003b09a54dd595dcab1d64aee5ccaa6c3dfdb36502"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.35/hkj-0.1.35-linux-x86_64.tar.gz"
      sha256 "f1c93e8deb5f3d6f2db1d8da44777afc91183d477b4fe8c0e4cad7eec324bf51"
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
