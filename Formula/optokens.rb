class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.144"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.144/optokens-0.1.144-macos-universal.tar.gz"
    sha256 "404e87a739654bfb2c147fec2dc472f4754b713a8fcc695aeddfe4fd435bdb0c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.144/optokens-0.1.144-linux-arm64.tar.gz"
      sha256 "da4a25f68349ba2f3ad677f6201ac7ddb0b002f5882864615d4c822a3621b5b4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.144/optokens-0.1.144-linux-x86_64.tar.gz"
      sha256 "4355fe74d6e4b606d726223c586043333ac3b0cdcc5629a280ee07e958c9433c"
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
