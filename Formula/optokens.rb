class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.139"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.139/optokens-0.1.139-macos-universal.tar.gz"
    sha256 "85c55442ceefb7146cf87dd8eb220b7292ab4a0b12dce833c35add84503393d1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.139/optokens-0.1.139-linux-arm64.tar.gz"
      sha256 "e24738a4962a0ff37ad8470c79e409ce0049c0ae5f5a455ebf4df94b1fc2b58a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.139/optokens-0.1.139-linux-x86_64.tar.gz"
      sha256 "09324499fe62d32f28bd70b066d8350de15661c594b97a75b434ef65940bb96d"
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
