class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.104"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.104/hoist-0.1.104-macos-universal.tar.gz"
    sha256 "a63acefe1e77067169616b55c431c6f333e9315e10bd73400e871b20b9539572"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.104/hoist-0.1.104-linux-arm64.tar.gz"
      sha256 "6fd74d4e5bbb070ee09ada3c7d0760d79fee218a669982c2cfe1d603c92ee755"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.104/hoist-0.1.104-linux-x86_64.tar.gz"
      sha256 "bbde30f8c90d5ba3659c50b9c6a652f8e064b0808506b40e2fd4a75ee5f0f7a3"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
