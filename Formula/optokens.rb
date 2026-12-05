class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.54"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.54/optokens-0.1.54-macos-universal.tar.gz"
    sha256 "a4682beb5e762900181666530d5d7c93a99dbf92305f8f8aabe2b64c917115c2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.54/optokens-0.1.54-linux-arm64.tar.gz"
      sha256 "d04f0f402768fc3ae9765e588fb8e0fca6e3b5e4ed1fcf5b8f895ad0bf3f8aec"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.54/optokens-0.1.54-linux-x86_64.tar.gz"
      sha256 "d891cf3b0a6c947e33b7e26885ac333f64f18e57d241d961e0487909b8ed42a0"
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
