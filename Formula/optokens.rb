class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.119"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.119/optokens-0.1.119-macos-universal.tar.gz"
    sha256 "4f88a03fad99db6e62d20447ba878725aa937edefd1ffc5af0d2b0e8d990f81f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.119/optokens-0.1.119-linux-arm64.tar.gz"
      sha256 "7cbfd2ec4579c2c6ba8280f39484aac5dd0d14e00fcee519092aaf702ece1915"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.119/optokens-0.1.119-linux-x86_64.tar.gz"
      sha256 "efe09ae3b0b315eeb8f48bcdf24891f275f7faaec2bd635ea8827027f0e4222a"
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
