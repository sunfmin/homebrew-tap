class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.67"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.67/optokens-0.1.67-macos-universal.tar.gz"
    sha256 "9e0c7429d424c4199fa1b8b5a9fffbe33cc596d80ad46e7826ce30b8a11f9847"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.67/optokens-0.1.67-linux-arm64.tar.gz"
      sha256 "20619bce13a572a80a33fb7f9a8658ffa7736a9657851cc5b76f6a24ee6a0cd9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.67/optokens-0.1.67-linux-x86_64.tar.gz"
      sha256 "07537f7b7747e44f33365ca0ba86e2ebe7cee5d0f46ca97481f8dc84fd842121"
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
