class Hkj < Formula
  # audience: agent
  desc "Answers questions about a company's books from a Chanjet 好会计 backup"
  homepage "https://github.com/sunfmin/hkj"
  version "0.1.36"

  uses_from_macos "curl"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.36/hkj-0.1.36-macos-arm64.tar.gz"
      sha256 "ec119a73d00fe9f423abec2ebd4d28b1269b0f1107991dccad2e1269d5105b49"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.36/hkj-0.1.36-macos-x86_64.tar.gz"
      sha256 "0855e877a5f8962dbd31615a85ff680ce02553c21c03d7544af2e9010bccb9a9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.36/hkj-0.1.36-linux-arm64.tar.gz"
      sha256 "bbe27c12eeb9ce3dccd7c4733d7ce9ad2d69909cac200d40dcb87197f2d40730"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hkj-v0.1.36/hkj-0.1.36-linux-x86_64.tar.gz"
      sha256 "708e621ef114ca6ccdfc74b965891dd3ee43b3223930e7a60b5924918bbb7a6c"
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
