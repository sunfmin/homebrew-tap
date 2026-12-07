class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.87"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.87/optokens-0.1.87-macos-universal.tar.gz"
    sha256 "64fe9a91b0c030dbda37c975be786b36356e558dca054e1804b5e250437fdf92"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.87/optokens-0.1.87-linux-arm64.tar.gz"
      sha256 "dd0309b93125e22036988b4e98df09022347f16d819510703c610742a8d2965f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.87/optokens-0.1.87-linux-x86_64.tar.gz"
      sha256 "e2a32ae141e9ed321548e5caf125be22c4236b32462234af09a1681038617dd3"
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
