class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.140"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.140/optokens-0.1.140-macos-universal.tar.gz"
    sha256 "30dce42c930c102e5844ef2045a0575fa3add491ca651b81ae54c082de17df67"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.140/optokens-0.1.140-linux-arm64.tar.gz"
      sha256 "cf3e8fc632a1bbf5f5d7207a187a0a0a05900f221126cea3026d0af6b877d103"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.140/optokens-0.1.140-linux-x86_64.tar.gz"
      sha256 "3a339eab58e68e5c008c4ec6111b8d9c33b7aa8648754f65f08dff6cc3eab3f6"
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
