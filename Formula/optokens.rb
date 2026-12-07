class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.86"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.86/optokens-0.1.86-macos-universal.tar.gz"
    sha256 "71e6e36290d162f90a7221687ef651c4fd64d7959a8214ef8f7145253a9537d1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.86/optokens-0.1.86-linux-arm64.tar.gz"
      sha256 "62433af0f83ef4bd65e31cb578d7ef8db99e5af55680c5790e317a6a5c65cdaa"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.86/optokens-0.1.86-linux-x86_64.tar.gz"
      sha256 "7d3267a38c90fb6c350bdbcc0a6aeba651a83e6c5c97831c24b085ee41aee9ab"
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
