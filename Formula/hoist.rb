class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.119"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.119/hoist-0.1.119-macos-universal.tar.gz"
    sha256 "4fadd9b13a4246937f1baef45d41a76aba693406b513552af5027e2d229e410b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.119/hoist-0.1.119-linux-arm64.tar.gz"
      sha256 "497e6f3f7f29fcda0827c607d30f759c904822c1650a73da9fe49dd9ff178be0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.119/hoist-0.1.119-linux-x86_64.tar.gz"
      sha256 "33b1399226e23b82a53abac8df30ed0449cdb1262419773ed0f94a450a092508"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
