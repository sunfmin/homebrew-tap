class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.150"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.150/optokens-0.1.150-macos-universal.tar.gz"
    sha256 "54f02b34d73aa4a054794d86514d5a9ce7c015adece29b5f9d746e4ca8c1568d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.150/optokens-0.1.150-linux-arm64.tar.gz"
      sha256 "ef4f4445d9b4ea4aab7adb5947c0b25cc5748c4da3290ad1f542f313e4957ba4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.150/optokens-0.1.150-linux-x86_64.tar.gz"
      sha256 "941c91c42be0fb4f228e2aaab8e0e753b39c5b79a38a45f6bde764701cc41ea5"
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
