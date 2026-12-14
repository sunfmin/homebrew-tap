class Hoist < Formula
  # audience: agent
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.94"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.94/hoist-0.1.94-macos-universal.tar.gz"
    sha256 "6ce0cc396421fed9205fde5f5760166d475413552e815336b1f1f8951990c1fd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.94/hoist-0.1.94-linux-arm64.tar.gz"
      sha256 "5d9d393198c5b0d08bb57e3e40bc7f9b5454499079bb9c433e32c9b602f9a562"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.94/hoist-0.1.94-linux-x86_64.tar.gz"
      sha256 "f9ff2ab6a17d63f7103d903e5d7cf62dbda52294f37bd219e36a32953fc8320f"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
