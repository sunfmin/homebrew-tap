class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.145"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.145/optokens-0.1.145-macos-universal.tar.gz"
    sha256 "057fbc815ae727fd78d27f6c1cbb0f846c52799725902af0b77b7b127c371510"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.145/optokens-0.1.145-linux-arm64.tar.gz"
      sha256 "82a006df6a8f65b996a58644795f3fd38694b5d66ad0d3e009fabea3790ab541"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.145/optokens-0.1.145-linux-x86_64.tar.gz"
      sha256 "735a22e989780ed10ed2b80334282c39825f317292c01855e7f204c36b9364ba"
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
