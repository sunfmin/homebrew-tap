class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.62"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.62/optokens-0.1.62-macos-universal.tar.gz"
    sha256 "9c20587e9c9f165b7c6908db072d6a5539c641156f19553731a425da422c98ff"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.62/optokens-0.1.62-linux-arm64.tar.gz"
      sha256 "b5c40a76d8ddc1d6f5648a9aa561b80ab964082a870d041c966ab9ad5027dd95"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.62/optokens-0.1.62-linux-x86_64.tar.gz"
      sha256 "3e72e835aa83b92af5807db0adcd3cae3fbde1f06327107299b7113113c87480"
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
