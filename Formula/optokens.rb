class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.45"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.45/optokens-0.1.45-macos-universal.tar.gz"
    sha256 "548ce0edc5f769460e51bf7471706c207bbdaeae3a0f60a4572151217c9efd9f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.45/optokens-0.1.45-linux-arm64.tar.gz"
      sha256 "020428e748e27a3073e18e5d29168dfede262a20db595b234d07ea7b6a892500"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.45/optokens-0.1.45-linux-x86_64.tar.gz"
      sha256 "b269f20c699ee2832488857269439b5b7471c2e213a4f8a99ac3ff442f0387d7"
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
