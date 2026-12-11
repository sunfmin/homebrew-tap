class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.123"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.123/optokens-0.1.123-macos-universal.tar.gz"
    sha256 "c7296d1a8c42c4294e69ae172a7a4cdb8c6da218ea95e51c0bbc38552b821972"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.123/optokens-0.1.123-linux-arm64.tar.gz"
      sha256 "01c0addc9905ef48f3b3bf7ea1a744afd0cb2cb8cf0152c8c4ce290d33e44937"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.123/optokens-0.1.123-linux-x86_64.tar.gz"
      sha256 "8a9200d59463107ff7c9db42193e99ef965fd3f463c8f2c1d381365d6dad077c"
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
