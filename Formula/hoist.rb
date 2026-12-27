class Hoist < Formula
  # audience: agent
  # agent-when: Use when deploying a service to cloud VMs: a release, migration, rollback or its logs, or a change to its hoist.toml.
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.125"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.125/hoist-0.1.125-macos-universal.tar.gz"
    sha256 "74d36d0a3ba183aeda2e694c420b9c0084c65097805e98648c4ff1b228a6eb96"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.125/hoist-0.1.125-linux-arm64.tar.gz"
      sha256 "79977d4167b7e6b156bd099ff219c41852f743ebcf59112fe7c138b80abc5732"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.125/hoist-0.1.125-linux-x86_64.tar.gz"
      sha256 "4ea5501d73f714d0ae30c5ce34e63b09709fac153ad1806b0c0e9dd10c06602c"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
