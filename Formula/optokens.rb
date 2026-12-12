class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.127"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.127/optokens-0.1.127-macos-universal.tar.gz"
    sha256 "390a98737bfeb901d4ef65e39a95283c746b891381b3fe4009414f4cd0675945"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.127/optokens-0.1.127-linux-arm64.tar.gz"
      sha256 "98b3a6ca29e24514f9a75babedd89786f50481da7822b77b0a14a8b83d4eb413"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.127/optokens-0.1.127-linux-x86_64.tar.gz"
      sha256 "29fa4900b839010c84c632317302b7b0dc9294f73798e362515f68f13b85fd8e"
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
