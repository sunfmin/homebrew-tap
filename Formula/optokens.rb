class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.110"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.110/optokens-0.1.110-macos-universal.tar.gz"
    sha256 "426e60a70cba0e9e845d186034c4fa9820eff6c0e3812553cfef46f09ab3c30f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.110/optokens-0.1.110-linux-arm64.tar.gz"
      sha256 "fc564d7cfb72114fd3fb31ee43ea9dd586915040e49d656def62dad15824dd01"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.110/optokens-0.1.110-linux-x86_64.tar.gz"
      sha256 "9240928e3177507f520dc0a27cdf06c30200ab7cc42a46ae5458f59888684789"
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
