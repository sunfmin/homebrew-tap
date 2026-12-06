class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.68"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.68/optokens-0.1.68-macos-universal.tar.gz"
    sha256 "7f2046fb5eb047de7ac0a5f3caa6c5b442083e914e0f1db2f9fac024ba8b21aa"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.68/optokens-0.1.68-linux-arm64.tar.gz"
      sha256 "e6e1877c8d6c12e9a663b2176b54d9547fe3abeb52b7c97f443f10b2161fb4a4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.68/optokens-0.1.68-linux-x86_64.tar.gz"
      sha256 "4446fb371041f1b9ec8accb57f153782cc48e52df97737b4e89a374d60223c31"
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
