class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.97"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.97/optokens-0.1.97-macos-universal.tar.gz"
    sha256 "987113e2a37a9909a5526155b3950f8f7ab91c93f8e21c96cc1493c83ade0964"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.97/optokens-0.1.97-linux-arm64.tar.gz"
      sha256 "1417b3341dfa61f3d5d7b872eb03aadab279246490068c937e8bb055ed72288e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.97/optokens-0.1.97-linux-x86_64.tar.gz"
      sha256 "9c65541f620fc78b27e784e2ff43a8f4e3864af87565bbfe5251934416dc4513"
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
