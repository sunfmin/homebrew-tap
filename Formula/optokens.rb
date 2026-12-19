class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.156"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.156/optokens-0.1.156-macos-universal.tar.gz"
    sha256 "433530e31ad57674de0e188ce9a840ec520e54d138b33da9b0e3f51fd3a16fed"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.156/optokens-0.1.156-linux-arm64.tar.gz"
      sha256 "49069f7955a1b7797138d0da181d18e45fa8ada79763a0268212dd0d3e2a3a58"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.156/optokens-0.1.156-linux-x86_64.tar.gz"
      sha256 "626fba214e97226573202ccfc94992cb77301163e0f29863c073ace7a8c6fbb9"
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
