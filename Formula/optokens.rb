class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.132"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.132/optokens-0.1.132-macos-universal.tar.gz"
    sha256 "4f0dc2baf18c0e677654332085c1fe3e9bd8f01d88a6f0cbcaa505bd7e0c5ff4"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.132/optokens-0.1.132-linux-arm64.tar.gz"
      sha256 "aea194d9b3ff2f706777e140c4487f188aa4f605e048f458307ff85f4f147b9c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.132/optokens-0.1.132-linux-x86_64.tar.gz"
      sha256 "076fbf2d9a4dc310b8e917a0a5017e7f05671bd9222873fa90a4c9044b3b0b05"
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
