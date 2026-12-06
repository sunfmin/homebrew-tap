class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.81"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.81/optokens-0.1.81-macos-universal.tar.gz"
    sha256 "2249d7f0bc9928617f87a98584b0eab3dadd403a92bd31d8dcafb8b049311957"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.81/optokens-0.1.81-linux-arm64.tar.gz"
      sha256 "bb8a7ebba2124ea2ca504bd8810c25c423777e24aca498c7f3d1b68f1f908fc0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.81/optokens-0.1.81-linux-x86_64.tar.gz"
      sha256 "755e1df3c4bbd0e435e8461514611e3419137c153ff51a9707d7ed8e708f51a2"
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
