class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.60"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.60/optokens-0.1.60-macos-universal.tar.gz"
    sha256 "681ddb44c502c9248b02893d543c8484efe619965ff4dd35a0e674940b95b631"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.60/optokens-0.1.60-linux-arm64.tar.gz"
      sha256 "74cc5b497c7ea5df7742df3beb7464bb08879e4326fbe9ae9c87a7268048f3d8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.60/optokens-0.1.60-linux-x86_64.tar.gz"
      sha256 "f0a88edc765a705136737db2d37f674a490cc1a5067fe07e02d1b826dd01a970"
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
