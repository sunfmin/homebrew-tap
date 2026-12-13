class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.133"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.133/optokens-0.1.133-macos-universal.tar.gz"
    sha256 "c8adeb882082f31033eb7be3351b464dc0b4df4cc96fe3071bdef63c606e9a47"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.133/optokens-0.1.133-linux-arm64.tar.gz"
      sha256 "88ec39c7f869fbd909238a01653e887a629ad7d5acbbfce02d240a3376fb5dfa"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.133/optokens-0.1.133-linux-x86_64.tar.gz"
      sha256 "84f1ac33840f4a9b37640387b0091cf691778a7106bde4f5397517fdea57e80c"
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
