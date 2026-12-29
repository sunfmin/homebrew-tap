class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret or a project's environment variables, or a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.164"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.164/optokens-0.1.164-macos-universal.tar.gz"
    sha256 "cbd4224d7482ac14261b22ddb60a8229229f6ed6ec5e13a15d000a92b5b89c8e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/optokens/releases/download/v0.1.164/optokens-0.1.164-linux-arm64.tar.gz"
      sha256 "9618d46e85009b05c08bf0eab42baa8b6e5750aa39593cee03c970ee69cf1a8e"
    end
    on_intel do
      url "https://github.com/sunfmin/optokens/releases/download/v0.1.164/optokens-0.1.164-linux-x86_64.tar.gz"
      sha256 "2f549775417795ca79d2fb239f9b5e29d6be4afdc7552233f080e991af26b2ca"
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
