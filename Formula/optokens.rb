class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.112"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.112/optokens-0.1.112-macos-universal.tar.gz"
    sha256 "6e49378f622a4fb3f95c584065ff331826979437ad3532dc085e76c3a9284eac"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.112/optokens-0.1.112-linux-arm64.tar.gz"
      sha256 "7becbb9aabbcc5774dff1b16c51db111abb0b3b372701ae17d5527f9181e1bf0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.112/optokens-0.1.112-linux-x86_64.tar.gz"
      sha256 "8f9679fd4cb6ae89522d3c852169b87b9943cc21a31ad84c4b19e0fc53544e99"
    end
  end

  def install
    bin.install "optokens"
  end

  def caveats
    <<~EOS
      optokens needs tailscale, on a tailnet, for `put --fields` and `init`: they serve their one-time link on the tailnet only.
    EOS
  end

  test do
    assert_equal "optokens #{version}", shell_output("#{bin}/optokens --version").strip
  end
end
