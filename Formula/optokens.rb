class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.99"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.99/optokens-0.1.99-macos-universal.tar.gz"
    sha256 "cae47bf71aa2dd801faab32916ba636111d348b38cf4d6f0cb3afdfa32432133"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.99/optokens-0.1.99-linux-arm64.tar.gz"
      sha256 "04b30291cbb66d97b08b3c464863647d8583766cea9659513eef373c3cad0a33"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.99/optokens-0.1.99-linux-x86_64.tar.gz"
      sha256 "1642dfeff1a4b9db0217cd36de41201beea12b3caf3d00186106057435286202"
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
