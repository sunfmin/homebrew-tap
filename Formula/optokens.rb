class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.28"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.28/optokens-0.1.28-macos-universal.tar.gz"
    sha256 "8ad9d78a4a7ed6310f574c4448cdcd8c847fa4bd535b784b123f75bbd4ed7d81"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.28/optokens-0.1.28-linux-arm64.tar.gz"
      sha256 "71f456742013833fd242c875f1b90b436ecc823aae7bc5c3c9c209c4469c1c34"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.28/optokens-0.1.28-linux-x86_64.tar.gz"
      sha256 "cb6b5210bf445ce797c243e9d0f5f6de281a12df7e51cdfe883542357195695f"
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
