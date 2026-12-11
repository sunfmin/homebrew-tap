class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.124"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.124/optokens-0.1.124-macos-universal.tar.gz"
    sha256 "67439bdd5faf6ddeda2d755eef82955a0aa970a039ec9d6b735563b4f86c7072"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.124/optokens-0.1.124-linux-arm64.tar.gz"
      sha256 "fdacbfa45db43c96b381cd9ed4ee2a813b75116fc1697faf706a98c31925ed66"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.124/optokens-0.1.124-linux-x86_64.tar.gz"
      sha256 "f8775db716d692b34c88489a39b11733b353010e3c582621559bda45cf7192ec"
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
