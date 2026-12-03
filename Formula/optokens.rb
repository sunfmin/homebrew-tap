class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.42"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.42/optokens-0.1.42-macos-universal.tar.gz"
    sha256 "f22fbb4ffd7727124e0ddd231945a265de59b8541b92ca51127a5dcdef06df43"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.42/optokens-0.1.42-linux-arm64.tar.gz"
      sha256 "6a2f2c92c1dc90e1c693b2de755d241a2a0a0441a98bc80946098346f40c28ec"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.42/optokens-0.1.42-linux-x86_64.tar.gz"
      sha256 "a8346d9d0cab182cf6a52c8a2f11bc761eccc4c658eee83ae18ddaedd389e94e"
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
