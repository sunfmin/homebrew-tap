class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.109"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.109/optokens-0.1.109-macos-universal.tar.gz"
    sha256 "21b9b5b935190d00411c34d65de34355e59db193828de7cbeea0a57371dda803"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.109/optokens-0.1.109-linux-arm64.tar.gz"
      sha256 "c4f6265e6793fc4da3e7b4f367de0c766cc13c004a1705fc073e331a195950ea"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.109/optokens-0.1.109-linux-x86_64.tar.gz"
      sha256 "b41330a9585e911f6506cde92e338d14c315000c7ac0dea7357ae8996b82d0c9"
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
