class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.51"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.51/optokens-0.1.51-macos-universal.tar.gz"
    sha256 "4b8025b1b3d16afd0f34b489acd68c598780a60653210530a123433f6a3a653e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.51/optokens-0.1.51-linux-arm64.tar.gz"
      sha256 "575d4faf977df436b038122f300eae1cecdc871cb7fb17013a45dba93dd1236f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.51/optokens-0.1.51-linux-x86_64.tar.gz"
      sha256 "c3e3da1b49ef4d7802e81913aaf7a34c65cf404eea709ce8a7dd0d457f72d865"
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
