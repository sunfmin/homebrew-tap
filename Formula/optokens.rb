class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.35"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.35/optokens-0.1.35-macos-universal.tar.gz"
    sha256 "836f8e017ec2b62c2ca15d0ba3b8f1a72ba02949456aaf54aa42394cfb4e2f98"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.35/optokens-0.1.35-linux-arm64.tar.gz"
      sha256 "1aefec71a62bde351ac337d998bfc26cd5deca8674260cd4c26a8689766e68c7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.35/optokens-0.1.35-linux-x86_64.tar.gz"
      sha256 "a9c88934569f9d09f8cc52fcc5afa907622813871cf2ecfdb266a2f75649f2bf"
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
