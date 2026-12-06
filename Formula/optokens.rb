class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.72"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.72/optokens-0.1.72-macos-universal.tar.gz"
    sha256 "d91cbb1a5699f3f0ffe80d4bdf06935ce4709a1374a2f6d3f385708eadeca857"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.72/optokens-0.1.72-linux-arm64.tar.gz"
      sha256 "bb918fa93039f553da2a96cf182f593b80b07e6a5067f5424a3d4bd2ccf61eac"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.72/optokens-0.1.72-linux-x86_64.tar.gz"
      sha256 "aa19f73037a9ce43f31e32dc77819f90e288a656b68ac0f436e0890545369ae2"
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
