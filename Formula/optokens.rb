class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.34"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.34/optokens-0.1.34-macos-universal.tar.gz"
    sha256 "dccaf48b2186d123bae62b37332a3ece061f595c76de245ea5e12d33dd0bc85d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.34/optokens-0.1.34-linux-arm64.tar.gz"
      sha256 "942325e1ca65b92f089e3b558658deccdda03eece69a84116d031f2db93a8a22"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.34/optokens-0.1.34-linux-x86_64.tar.gz"
      sha256 "a019fb1cdb1c5ce12b4dc970e1cd866bdba4ee6ce0cfa3d7e2b31727a2d8d569"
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
