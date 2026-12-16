class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.152"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.152/optokens-0.1.152-macos-universal.tar.gz"
    sha256 "1754781ef2545aeefa149af4935c427024aeee0f950f27586a0eae4b77be341c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.152/optokens-0.1.152-linux-arm64.tar.gz"
      sha256 "39c4ae67f14ffbf7c9a12bdd8326798c99662e7573236ed8a28dbf0c03ff6f32"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.152/optokens-0.1.152-linux-x86_64.tar.gz"
      sha256 "b2bdeabcaabf1bf29e9cb0eb497ca225d99013f23a05f6927b47c6a3c22766a1"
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
