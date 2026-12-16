class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.148"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.148/optokens-0.1.148-macos-universal.tar.gz"
    sha256 "59e8d0c38ab827e2f6e35670dec8a6d510112148be3b85c3ea5ac5294c4c1d9e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.148/optokens-0.1.148-linux-arm64.tar.gz"
      sha256 "21c44d4f859796cdba15ca093f5d3393e2170a99f604162201fc7c4f5efa26a4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.148/optokens-0.1.148-linux-x86_64.tar.gz"
      sha256 "df48b4812be66242ed203b4748f7abd521b69de6e29e43ab81a3fa22e05c73a9"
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
