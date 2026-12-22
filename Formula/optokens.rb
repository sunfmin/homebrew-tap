class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.158"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.158/optokens-0.1.158-macos-universal.tar.gz"
    sha256 "7864c0778bc03cfe8ae6fb03dcf3d71762eeb8ce07d9d5edb279615317e63447"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.158/optokens-0.1.158-linux-arm64.tar.gz"
      sha256 "4233feb09146bfc30a2dc5e585c713ba2d67f7499fc4de6fd3ecc14ba3a807d0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.158/optokens-0.1.158-linux-x86_64.tar.gz"
      sha256 "1f2ad46e699d91f097af31d277e4cf6582de2cfe05cfad52e643988b567ff531"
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
