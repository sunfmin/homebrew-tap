class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.155"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.155/optokens-0.1.155-macos-universal.tar.gz"
    sha256 "861631034cbcdaf9971351bb839893fe2d944d0648e35aefb803c9730fae9bd4"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.155/optokens-0.1.155-linux-arm64.tar.gz"
      sha256 "3ed8d5a8f763b739a10bfcc50c551333042c4ccbb51b4f8b5d17a2aa072963ff"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.155/optokens-0.1.155-linux-x86_64.tar.gz"
      sha256 "4e1ca07318c38b104bb336ed3730523112d597f313d018601dae3bbd5825e22e"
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
