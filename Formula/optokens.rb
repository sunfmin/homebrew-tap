class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.126"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.126/optokens-0.1.126-macos-universal.tar.gz"
    sha256 "109ae5194ab5408d0b8fd903de9882823b20baf22c808c6c905fc94d5ba1e548"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.126/optokens-0.1.126-linux-arm64.tar.gz"
      sha256 "7668abe8f01d741946acff1cfe39d7896d0913f98601cff827a30d85fd88f418"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.126/optokens-0.1.126-linux-x86_64.tar.gz"
      sha256 "56ea819cbc8694f5c158e77e6aab71a0274763142b0e753d35ab547eb4331170"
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
