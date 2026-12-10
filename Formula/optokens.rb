class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.118"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.118/optokens-0.1.118-macos-universal.tar.gz"
    sha256 "8446880c3798c9323fd458942d46b61fb538e994a0a10dc6a58cb25a3e3054c1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.118/optokens-0.1.118-linux-arm64.tar.gz"
      sha256 "edaa028ec3ac9ec1b6f8e09052c0844a7d802bcc406feeb8d8dfdb5c5800c899"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.118/optokens-0.1.118-linux-x86_64.tar.gz"
      sha256 "beb7a472b859f8f9bf8258d6d1c1deee84f779f629d513901fcc28fe9c459898"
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
