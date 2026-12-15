class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.146"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.146/optokens-0.1.146-macos-universal.tar.gz"
    sha256 "441d5a0e1c5ab54d43554e038289f70cafa8c00e20f7a48cf497e416b55c2779"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.146/optokens-0.1.146-linux-arm64.tar.gz"
      sha256 "8d09172e80a6cea439cf4cb3bb67bb2b50623b4a5424c6276e4b01af4986e48f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.146/optokens-0.1.146-linux-x86_64.tar.gz"
      sha256 "e6848f4ff768143da8fb7e11b385c1d06616722ab15f12dbd5b2e38a9e11ac26"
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
