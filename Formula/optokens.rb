class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.159"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.159/optokens-0.1.159-macos-universal.tar.gz"
    sha256 "17760262cba02bbffdcaa6252ac5a7223c09046717d58e832c0f62108b697839"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.159/optokens-0.1.159-linux-arm64.tar.gz"
      sha256 "7417ed68152995a378f67680fb57f2b55a7a59814904081169dcbd1da2f36c1e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.159/optokens-0.1.159-linux-x86_64.tar.gz"
      sha256 "e1fd8c5c78cedded2f7988487747b030952e24ca3460d493e86196f95f2995b2"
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
