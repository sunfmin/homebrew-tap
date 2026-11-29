class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.24"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.24/optokens-0.1.24-macos-universal.tar.gz"
    sha256 "63ff4019c4a6a68c3ec98bdd25985137180dbbbfc3fae6a30b32ad63eb5c31e2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.24/optokens-0.1.24-linux-arm64.tar.gz"
      sha256 "096ce51cef0c49793dcdb6be5a57ba365222f80c6a58a52b881c7ffefcad9d58"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.24/optokens-0.1.24-linux-x86_64.tar.gz"
      sha256 "d636c9ccb9509a506320084aba260d4ee6bb45f402630769f4b082d93b5f54ec"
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
