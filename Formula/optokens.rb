class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.121"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.121/optokens-0.1.121-macos-universal.tar.gz"
    sha256 "704c86db037ffacd78f6f226ab23188b49cf93f2f6a1af26acc743d02792b0ff"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.121/optokens-0.1.121-linux-arm64.tar.gz"
      sha256 "cbb18891a2ccc8470eda1334edb0749e4cfcfb226a4d0d6f1efd92b482c8cd9f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.121/optokens-0.1.121-linux-x86_64.tar.gz"
      sha256 "1e6d91a3e2111bc45c46058a7164ecceab81e1431cc12aae3a99ad4acf36a74a"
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
