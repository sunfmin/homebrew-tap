class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.97"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.97/hoist-0.1.97-macos-universal.tar.gz"
    sha256 "19cde5c3b01887d232d71755c87d5d2d65651f1a7a1547b11ecc7260b411cb46"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.97/hoist-0.1.97-linux-arm64.tar.gz"
      sha256 "c82009029b6ed4ffe9bc6b2301e8efdfcee563b696b60674e5a092b389da2354"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.97/hoist-0.1.97-linux-x86_64.tar.gz"
      sha256 "d10bed0f57c4ae9859dc1f074150181a7b547f7ad9807a7c085102e2411d3081"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
