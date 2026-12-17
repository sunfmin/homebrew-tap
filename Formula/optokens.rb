class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.154"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.154/optokens-0.1.154-macos-universal.tar.gz"
    sha256 "9188d5974ac6d78ca2ce50226ba17514a529fb191f24a8f3bbb9d8e7eccbf321"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.154/optokens-0.1.154-linux-arm64.tar.gz"
      sha256 "1356b1c24ee946cb7a31377f3d7f9012d645b53821b756de9ba1284131a4d178"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.154/optokens-0.1.154-linux-x86_64.tar.gz"
      sha256 "1c95e47d4f4e80db3288de1d3e1515ca4a54651b98d8bc126696fde58dbdbc05"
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
