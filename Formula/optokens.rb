class Optokens < Formula
  # audience: agent
  # agent-when: Use when a command needs a secret or a project's environment variables, or a person must enter one.
  desc "Keeps an agent's secrets in a 1Password vault and runs commands with them set"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.165"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.165/optokens-0.1.165-macos-universal.tar.gz"
    sha256 "3dc007d46b3426695d111c4bf13d7032aa73d963f7bd829f891ae36eddfb0e18"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/optokens/releases/download/v0.1.165/optokens-0.1.165-linux-arm64.tar.gz"
      sha256 "50bb3937c45099b8e64a4fa02401db0bcd984d7c128c6ff5345ef3f81d95affa"
    end
    on_intel do
      url "https://github.com/sunfmin/optokens/releases/download/v0.1.165/optokens-0.1.165-linux-x86_64.tar.gz"
      sha256 "4f1c637ceb94f9f8e0e494929fc208dad358a653cc2fc5889e60b6402f42eb9e"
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
