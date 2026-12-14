class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.137"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.137/optokens-0.1.137-macos-universal.tar.gz"
    sha256 "8fa9b8a5ebf89d2f2cd084de57097685629dbffe1b697e54fc304dc1800870d8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.137/optokens-0.1.137-linux-arm64.tar.gz"
      sha256 "c2bdac98d800d958f66b918f2b2f42f1fe94734d4696f22aeb45b078a7f18ab1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.137/optokens-0.1.137-linux-x86_64.tar.gz"
      sha256 "94388d4fba3ce438c0d26e6b78d85c32ad57df7a88b48412831e30d189209a63"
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
