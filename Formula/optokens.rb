class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.53"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.53/optokens-0.1.53-macos-universal.tar.gz"
    sha256 "352a8fbf3a7f893860f12719acb0bd03f0b1fed5534efe377875a3eb97493998"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.53/optokens-0.1.53-linux-arm64.tar.gz"
      sha256 "27e27f4f734b941ebfdac3f5f09f3ce97f2811366475771e79b03b82605db6a9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.53/optokens-0.1.53-linux-x86_64.tar.gz"
      sha256 "fdcce5fae7585a4a8a53b25b897ba685aa9ee10871d45474a6227145c69e40e2"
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
