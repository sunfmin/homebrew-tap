class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.73"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.73/optokens-0.1.73-macos-universal.tar.gz"
    sha256 "46ed237fa4729d6f4c49e0c5e8a31bfcd64e62522f9e0306920eeec72d5bf835"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.73/optokens-0.1.73-linux-arm64.tar.gz"
      sha256 "cfbd3f3f7eef8e10a10c6e92b28a738329ab803410b893c135809b6cc0162218"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.73/optokens-0.1.73-linux-x86_64.tar.gz"
      sha256 "22f801cf541bc37c2ab5fb64b54953dbbaadd0226bc3f1834edbe0d0ad70d212"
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
