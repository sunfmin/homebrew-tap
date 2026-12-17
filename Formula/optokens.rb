class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.153"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.153/optokens-0.1.153-macos-universal.tar.gz"
    sha256 "9d4fd5cc6ad606b6a34f9a30226339a2856b0532e5420650284012d80343d723"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.153/optokens-0.1.153-linux-arm64.tar.gz"
      sha256 "6b344601648a2e0cd96bfa0509ee3736a57535c0cd48aed5ea9246059ba36039"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.153/optokens-0.1.153-linux-x86_64.tar.gz"
      sha256 "d23678cc3ee3070799fbd60f13d94b15de53d2d98090aaeed9917c3810c6b786"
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
