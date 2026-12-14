class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.100"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.100/hoist-0.1.100-macos-universal.tar.gz"
    sha256 "baa950ed7da090151d98654038acd375c8599da9cf8c9c73e846ddcb8e1c948c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.100/hoist-0.1.100-linux-arm64.tar.gz"
      sha256 "32252bee06a8d35815833eacf434af7f6a61b1fec1cdefb7e84b6c69c8bd8973"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.100/hoist-0.1.100-linux-x86_64.tar.gz"
      sha256 "f8609137911ce9630ae52be9ee2523057e2b707b67e77a7c641707d1165373b1"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
