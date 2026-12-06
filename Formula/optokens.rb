class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.74"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.74/optokens-0.1.74-macos-universal.tar.gz"
    sha256 "6780befc503716d15ceea92822da76fbc21b6f4d78e4288f3fbd2f4b1dbc034a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.74/optokens-0.1.74-linux-arm64.tar.gz"
      sha256 "f6bec0ebd301a2361d62a57e7c3e464c7d0082b612b7cc5819889491cf873aff"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.74/optokens-0.1.74-linux-x86_64.tar.gz"
      sha256 "3d875854bebfba4e5cd0933104b2973c5e0df0c8ff48d19ee50741760f4ed041"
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
