class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.52"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.52/optokens-0.1.52-macos-universal.tar.gz"
    sha256 "9e97d0288b3569e814c765633916395bed97c8000e40a31a4d270ca456163225"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.52/optokens-0.1.52-linux-arm64.tar.gz"
      sha256 "8e4b4e921c9aad2732bfe01c7f806b477819765e8591de35ae353f4d2a82a9dd"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.52/optokens-0.1.52-linux-x86_64.tar.gz"
      sha256 "26045d8dab283af82bb444218895b984ca5e4b31e60479c1e3fa3190e069c54a"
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
