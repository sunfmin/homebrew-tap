class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.38"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.38/optokens-0.1.38-macos-universal.tar.gz"
    sha256 "b075cc56857c7966cc8a747201ef4d5e89d2fc109c5cd40b836c9577da13a845"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.38/optokens-0.1.38-linux-arm64.tar.gz"
      sha256 "7353f37e11ce937405183a2a78b2b5374c35b3879b7c8f78718108c5d44c029d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.38/optokens-0.1.38-linux-x86_64.tar.gz"
      sha256 "b8d817b7afe592962535cb731437d890104da58ac54a171e261d7a79acef336e"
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
