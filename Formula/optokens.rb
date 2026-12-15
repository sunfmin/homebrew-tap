class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.141"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.141/optokens-0.1.141-macos-universal.tar.gz"
    sha256 "589c0481c6cf2c180b1d9bd93030d41dbb6d9dcfee1c52236602a032eff7b568"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.141/optokens-0.1.141-linux-arm64.tar.gz"
      sha256 "6657e6f628aee2cfb4d383f20cea52f143f560a872faac2cdbbfdde75a06ed28"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.141/optokens-0.1.141-linux-x86_64.tar.gz"
      sha256 "447586de6538cfa2873b70ff51418a73584564dbdcef28127914bf7fef171809"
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
