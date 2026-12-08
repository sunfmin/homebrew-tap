class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.102"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.102/optokens-0.1.102-macos-universal.tar.gz"
    sha256 "360ecf80d44e117e399bb77eb73e281c0adb16d66f7be506cfc74b65862b6e0e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.102/optokens-0.1.102-linux-arm64.tar.gz"
      sha256 "fe631a210c4cce5b56641b159107ce3323c3d5d99ead97a3b32ec5dd45766aca"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.102/optokens-0.1.102-linux-x86_64.tar.gz"
      sha256 "40c0fa35ad55d5ed35f4e83a8e9b98af3cd1134b0cfb622b4080008c4b0880c5"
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
