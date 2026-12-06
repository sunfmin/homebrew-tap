class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.75"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.75/optokens-0.1.75-macos-universal.tar.gz"
    sha256 "4efca6455681dc18b3da6fd360f2c3c3089dbb423c35564eb752e7e22ca248dc"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.75/optokens-0.1.75-linux-arm64.tar.gz"
      sha256 "b838bc7d3161bcf296d6863be1618cf609ae9367b200f277438073ac3fd47076"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.75/optokens-0.1.75-linux-x86_64.tar.gz"
      sha256 "f2cc3104ede092523c988137e81f1287678b3fe328af19615d7ad3f0712837af"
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
