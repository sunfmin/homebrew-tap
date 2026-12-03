class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.39"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.39/optokens-0.1.39-macos-universal.tar.gz"
    sha256 "277fa8fd6e2a70aa6279c9bea22e616795754b0f67fd2c46ccf3719a13c6f39b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.39/optokens-0.1.39-linux-arm64.tar.gz"
      sha256 "804c1b9ee325175e6ece464b77e77728742c3a8322744fcdf29bce24b5428896"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.39/optokens-0.1.39-linux-x86_64.tar.gz"
      sha256 "921e4b8cac0f85184cfc3686665549486efb8c1daef284f9ef84a7e4c66b792d"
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
