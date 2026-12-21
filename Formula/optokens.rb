class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.157"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.157/optokens-0.1.157-macos-universal.tar.gz"
    sha256 "1c45c8e26e9c9735f2c740185d79e821c0daac0a068ecc1aa06d5df856e265fc"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.157/optokens-0.1.157-linux-arm64.tar.gz"
      sha256 "3f5bc118845a17bccf3fea669d095a8e0106e9d068b0bf295a010499241cd5a6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.157/optokens-0.1.157-linux-x86_64.tar.gz"
      sha256 "b52121aa71bd09aaddaa265f510c9a332486bfeb82efd12114b9e5d79466edd1"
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
