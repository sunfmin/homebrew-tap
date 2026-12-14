# audience: agent
class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.135"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.135/optokens-0.1.135-macos-universal.tar.gz"
    sha256 "9cdb59e23f1468fe2c40196a60295b0312aebf6780d648da214d4300cc1d8cbb"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.135/optokens-0.1.135-linux-arm64.tar.gz"
      sha256 "1980434ced46fb86c341be1ec9c47666ad9fe099a54ec1a2c53ec1319013e24e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.135/optokens-0.1.135-linux-x86_64.tar.gz"
      sha256 "5ed63d5ca8136c45866af576f363ee8385c638b7dde6290dd3934a0f57186814"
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
