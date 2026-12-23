class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.160"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.160/optokens-0.1.160-macos-universal.tar.gz"
    sha256 "19e234676043915dfdde7a0169c877a0dd364a65cbf2f883ca526c94d8cff6eb"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.160/optokens-0.1.160-linux-arm64.tar.gz"
      sha256 "9d2882578bf52b4bc56b565d9705b244bbaf0a89a483aa8a86b7487b8262225c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.160/optokens-0.1.160-linux-x86_64.tar.gz"
      sha256 "ac2030b7e08746aa8146fe155897ba9829ac74e552292a4fd2db8cc624f8e703"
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
