class Optokens < Formula
  desc "Keeps an agent's secrets in a 1Password vault through a service account"
  homepage "https://github.com/sunfmin/optokens"
  version "0.1.47"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.47/optokens-0.1.47-macos-universal.tar.gz"
    sha256 "4ac24a994df0dd8df88029d5b928396e8bdbe27dda2c81e77f1384ec9fa37095"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.47/optokens-0.1.47-linux-arm64.tar.gz"
      sha256 "ca78d8cf3989fbc18d7fc6176c2c65556790e85217ca2ebf227dbc164d9edf01"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/optokens-v0.1.47/optokens-0.1.47-linux-x86_64.tar.gz"
      sha256 "2a44e1d8993cdd5f439d116789824920674a657ad7eb3a335cc3aa4e2a3a6fc8"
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
