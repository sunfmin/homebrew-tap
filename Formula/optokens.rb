class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.149"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.149/optokens-0.1.149-macos-universal.tar.gz"
    sha256 "29256d4eee76867b883768130716ba084394c08735afe3ca88c0422f1f0b1a38"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.149/optokens-0.1.149-linux-arm64.tar.gz"
      sha256 "fe95e28ecfde8c8db96c4ca8ed9898106c81d7065963931089606738c49e1ff5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.149/optokens-0.1.149-linux-x86_64.tar.gz"
      sha256 "1ee2c6dda6b305288a41433229604c6f6e73518bd360c77d2b6962b6817885f4"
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
