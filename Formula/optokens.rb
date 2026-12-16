class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.151"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.151/optokens-0.1.151-macos-universal.tar.gz"
    sha256 "da0f3eac90db1f4ee2b89d61862c829defe7577bed697f39cb956626f6297f5d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.151/optokens-0.1.151-linux-arm64.tar.gz"
      sha256 "01e17821a232638e91c0e65bd8632a72db85a5a5e7037282a132a369ca1cf912"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.151/optokens-0.1.151-linux-x86_64.tar.gz"
      sha256 "4b963e4d12033caf2807d49847b105baf0549bb43246953c93b94d0cfa476002"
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
