class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.25"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.25/optokens-0.1.25-macos-universal.tar.gz"
    sha256 "33ef0a34c7c1b37706bd45c3e671cd59055d3d7dbbb4e29a642efedc892176db"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.25/optokens-0.1.25-linux-arm64.tar.gz"
      sha256 "1c9d8a9f2cd904240458582de64a8027256326d9f973be9ada19e591b1c0faed"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.25/optokens-0.1.25-linux-x86_64.tar.gz"
      sha256 "b0a7f9fc6de14bba7df36b6261918216e3b1531d585049fe0773a78c8d4965dc"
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
