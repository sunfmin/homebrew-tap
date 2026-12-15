class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.147"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.147/optokens-0.1.147-macos-universal.tar.gz"
    sha256 "97a7302f55cacbfa12cb66d747ca7d6eb0647b4c71f761be180d689620483f99"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.147/optokens-0.1.147-linux-arm64.tar.gz"
      sha256 "fb353223d7992a4cd4f4ea394db69f8ecb3c1c57ddf77c106e1128999248d1e1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.147/optokens-0.1.147-linux-x86_64.tar.gz"
      sha256 "b6ecf13989d3f351107e6d2b0c7d26c811176488b50fe482c0814dbd723def41"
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
