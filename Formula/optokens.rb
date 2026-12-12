class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.129"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.129/optokens-0.1.129-macos-universal.tar.gz"
    sha256 "df3f10a893173b51dd2878f3e3ddb25d7d7b1b71965bbd26ff2b8f7c21ca6fe2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.129/optokens-0.1.129-linux-arm64.tar.gz"
      sha256 "8e0a689ac8ebf1c2ddf1b2bd8d8a890054065404cd5df34a244eb4ca14d6afa7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.129/optokens-0.1.129-linux-x86_64.tar.gz"
      sha256 "de347fe8ebcb606e88f68ebaec8466c9e2e4ca537d490800424658c61e725027"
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
