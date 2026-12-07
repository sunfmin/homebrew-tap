class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.96"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.96/optokens-0.1.96-macos-universal.tar.gz"
    sha256 "a9f4d6a336e7161d28f9d4349eca435fba482674478bfb8021484a3bc09b182c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.96/optokens-0.1.96-linux-arm64.tar.gz"
      sha256 "8ccb6e556626804efd8c7bb3a920833cbe0391e03a5fd432865cd8e3626c0467"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.96/optokens-0.1.96-linux-x86_64.tar.gz"
      sha256 "1aa45ff9244b2c4e44381f92013658e60eb06606b2e18af8ea4dd6dbbc83207f"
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
