class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.83"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.83/optokens-0.1.83-macos-universal.tar.gz"
    sha256 "d1c2a72faf18b80414721ae41df85f210aa4b466fb17500c4e6852f71cfdafe6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.83/optokens-0.1.83-linux-arm64.tar.gz"
      sha256 "a3e8d4db9e0e5d0d72e58ba36c78e90eb86282da4f74403fbf97cc66eeff2a71"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.83/optokens-0.1.83-linux-x86_64.tar.gz"
      sha256 "88b2310eb30e0141f7986bc4a64f03e86ebc500f9a914d1dec1cefba20eb1cc9"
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
