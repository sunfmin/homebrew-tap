class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.107"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.107/optokens-0.1.107-macos-universal.tar.gz"
    sha256 "fc3e4bccafb95cdfd7f257519b605668a4655cbe088f5d00c3fbc61cf1a958ae"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.107/optokens-0.1.107-linux-arm64.tar.gz"
      sha256 "29c3c2967627e1e30c84012385a717654f004f9196ddd97b021cb64a2dc183e3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.107/optokens-0.1.107-linux-x86_64.tar.gz"
      sha256 "5d02f0f90140d7990f2292cad44e9aeff38273ebfa4d2f4ffb1e380abc37e0da"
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
