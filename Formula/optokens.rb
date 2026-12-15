class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.143"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.143/optokens-0.1.143-macos-universal.tar.gz"
    sha256 "5f9eda2b9d3ab345092bd02bbe62f01e489925c2ca3e2f34d6c62fdbc10a07aa"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.143/optokens-0.1.143-linux-arm64.tar.gz"
      sha256 "af7e568002331ca1341a8a44f5a5eb9ee57a42c0a704b4e3b4720c64e2af21e4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.143/optokens-0.1.143-linux-x86_64.tar.gz"
      sha256 "a0b0b97f631639b990b9c52bc6d8ef2eeed271edc2cd54c7a161e65b219a71d2"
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
