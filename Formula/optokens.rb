class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret (an API token, a key, a project's environment variables) on a host where optokens keeps them in a 1Password vault, or when a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.138"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.138/optokens-0.1.138-macos-universal.tar.gz"
    sha256 "c919456b1392a338bd00af695f0dffef197cd5e0541867ddcbea7fbfa9d6249f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.138/optokens-0.1.138-linux-arm64.tar.gz"
      sha256 "22476c914d63222dbfda5a1186a54fcebfb3727f4286bdd2b83aa9e2205cc632"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.138/optokens-0.1.138-linux-x86_64.tar.gz"
      sha256 "bc1686d29315f7660e1c859e3d09f52cccf0fec0031e56178d92f8ca9db1e697"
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
