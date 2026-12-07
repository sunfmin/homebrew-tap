class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.88"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.88/optokens-0.1.88-macos-universal.tar.gz"
    sha256 "1ceba85270d7d7aaaa4e4e02f432293e25b2014d9e911db92c6e7b92e3f63cbd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.88/optokens-0.1.88-linux-arm64.tar.gz"
      sha256 "af595c48a92a80da9ef432cd313bb85b8f984ec7f03026c783fb8158749c80a5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.88/optokens-0.1.88-linux-x86_64.tar.gz"
      sha256 "576613467e9af4c0ebb040ca5490d560412cc2992e22e42c575b1f375558fca5"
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
