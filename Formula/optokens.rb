class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.162"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.162/optokens-0.1.162-macos-universal.tar.gz"
    sha256 "85751a5a9585a555f3354cee48af58400b266648489c752d56484a14542c7ff0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.162/optokens-0.1.162-linux-arm64.tar.gz"
      sha256 "74e7b3adea055ea0fb3344ef850c6442794d5443bfd7a1f5ef8badbbd146d2c3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.162/optokens-0.1.162-linux-x86_64.tar.gz"
      sha256 "3aae87b8f3ad092972b20bdd40cd19c8e82fbc12aeb2f07c8f26ff6d01dc8c7e"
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
