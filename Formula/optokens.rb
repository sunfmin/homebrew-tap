class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.117"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.117/optokens-0.1.117-macos-universal.tar.gz"
    sha256 "7d29a818c14f3e7c55d9f455282824f19192190234335a6ef706659e6df8275c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.117/optokens-0.1.117-linux-arm64.tar.gz"
      sha256 "1f075a2510ac4827733b89ae2b503452fa5c2e1d5dfa86e92db249adcb28e0fe"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.117/optokens-0.1.117-linux-x86_64.tar.gz"
      sha256 "f802f96dee8d998eb604a28a161bc60d6900f2068ff2860d88ac6e2762e594b4"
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
