class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.142"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.142/optokens-0.1.142-macos-universal.tar.gz"
    sha256 "f705745b3e3b45e516b3d10e576bbc6d46dc2e040f1d0dd7f1568166311bd5c3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.142/optokens-0.1.142-linux-arm64.tar.gz"
      sha256 "6713000f4286d082ff00e3ca27eea79d46b094a7c86f0d3f5aeea46a24bb65b5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.142/optokens-0.1.142-linux-x86_64.tar.gz"
      sha256 "ec5bf3e6908a532f0c08010c4f7236642bd735f1a063919c2acafe9eb3ba9d27"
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
