class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.36"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.36/optokens-0.1.36-macos-universal.tar.gz"
    sha256 "3e235c923472e7e343282d82d8724f09f95fa04901a391bbcc53b60a579caa8b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.36/optokens-0.1.36-linux-arm64.tar.gz"
      sha256 "25f5adf2cef1c72799555ddbbf02e9b798e25602935efe31d02fa0ba635e8843"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.36/optokens-0.1.36-linux-x86_64.tar.gz"
      sha256 "4d772f9809492496355c0e016de4e57c9ad9bd5eebf2e2929857124587c84a47"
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
