class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.48"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.48/optokens-0.1.48-macos-universal.tar.gz"
    sha256 "8ad3137d6821e7adeb3b2664c1990334e12bd7c0d164189e36c3bfb83be4af26"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.48/optokens-0.1.48-linux-arm64.tar.gz"
      sha256 "fb6fad814a19a4ca01eb8df38598ce06923323170aeb6b3e85fb2f850283c1b6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.48/optokens-0.1.48-linux-x86_64.tar.gz"
      sha256 "b164f222a8e5e4740854691a001c44956074254c67015393a004251652c53067"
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
