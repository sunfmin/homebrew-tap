class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.114"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.114/optokens-0.1.114-macos-universal.tar.gz"
    sha256 "4187e8286bebd6f6ffa960e2ca69d36772ad57ab862a62a1cff5c9f727963393"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.114/optokens-0.1.114-linux-arm64.tar.gz"
      sha256 "03df518466be22ceafcd03573bb53f732023c43d677307dfdd788c3fc9a22d6c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.114/optokens-0.1.114-linux-x86_64.tar.gz"
      sha256 "79e105795b22e3a85d5586654c1cffca926fe5e7cc575729b2db5fbf81dd99b8"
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
