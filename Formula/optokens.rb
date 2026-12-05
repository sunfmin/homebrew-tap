class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.58"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.58/optokens-0.1.58-macos-universal.tar.gz"
    sha256 "7049316bd2dddf210a31d181cd3faad8725c591f6f2f67a2338abc20917c8b1d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.58/optokens-0.1.58-linux-arm64.tar.gz"
      sha256 "9ede84371e17737a3eedbc74b799a16e8b21672f5a796aa122d2257ca4ae210a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.58/optokens-0.1.58-linux-x86_64.tar.gz"
      sha256 "29ec73d33df85d50a832a0b521ff8955f39baf8e92b0422945905b78836d2d7b"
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
