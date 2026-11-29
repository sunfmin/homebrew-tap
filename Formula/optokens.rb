class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.23"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.23/optokens-0.1.23-macos-universal.tar.gz"
    sha256 "906161249fa64d799f8fda8148b233bcdd4b60da3d24eff7f9aa0ed98396438b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.23/optokens-0.1.23-linux-arm64.tar.gz"
      sha256 "45c096ee8b7d93cf51ed51837eb9ec15c6424b74e59f84e291c865950e7a069a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.23/optokens-0.1.23-linux-x86_64.tar.gz"
      sha256 "6c11f53e04ec8df10950a04c342878de5a22b6a7b2d10388bab00b3cb8a66468"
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
