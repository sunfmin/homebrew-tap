class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.161"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.161/optokens-0.1.161-macos-universal.tar.gz"
    sha256 "b9c1ffcb71670e7b3afb9826cf4a90c4529e114104e0c89a971a8625b078af80"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.161/optokens-0.1.161-linux-arm64.tar.gz"
      sha256 "bde2367a27254c25f7fe601443fe6c4fc83c31688a7fb7926e32bebe4752a0da"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.161/optokens-0.1.161-linux-x86_64.tar.gz"
      sha256 "2c1c67996597e5e2197b0b4a0c03a24a47027989bfa860c7d5d1d25d5c546c58"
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
