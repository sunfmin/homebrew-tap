class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.136"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.136/optokens-0.1.136-macos-universal.tar.gz"
    sha256 "2b686db253757769ce2a7d442c7d9f706388f3ca9f14498ab1bcf7012a78a596"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.136/optokens-0.1.136-linux-arm64.tar.gz"
      sha256 "6a574f31781f242fee3feb5097467e73c6290f917842375b7008cdbf796a70b1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.136/optokens-0.1.136-linux-x86_64.tar.gz"
      sha256 "0d9d90048af52b03521aef26c40a8865f2ecd7faab29131e0c7264e5ba05d312"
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
