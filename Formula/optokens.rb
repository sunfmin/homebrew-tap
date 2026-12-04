class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.46"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.46/optokens-0.1.46-macos-universal.tar.gz"
    sha256 "f44334c4e1d5957f2d0ef12247b7a190686cdda57d25c7b619a291b54ccd3787"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.46/optokens-0.1.46-linux-arm64.tar.gz"
      sha256 "e22a73adb6c18e5dc9db361b6306234f9cab0611cc859798b7d218099323b75f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.46/optokens-0.1.46-linux-x86_64.tar.gz"
      sha256 "090f08d78076fcd0cefe7b86413cf1274a5855d9aa7c074198f5b50ecb988d95"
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
