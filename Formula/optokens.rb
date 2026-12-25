class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.163"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.163/optokens-0.1.163-macos-universal.tar.gz"
    sha256 "d785a0a09fa72cc49aed7830e2fe1a72b552c48d0b02d9e23aac412c10921eb9"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.163/optokens-0.1.163-linux-arm64.tar.gz"
      sha256 "bbcb70cb46e53e258c0f1156ec780593abfafa1fabf258bfca81bb7862e75baa"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.163/optokens-0.1.163-linux-x86_64.tar.gz"
      sha256 "534c6e215cee465572b99eba42a8fd3c2fcf7de7b9f178a524091e53223e8721"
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
