class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.116"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.116/hoist-0.1.116-macos-universal.tar.gz"
    sha256 "7378660b72c8c1702f8355604fd3104a624d6f144ff5a9f07406bbc2f0fd129a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.116/hoist-0.1.116-linux-arm64.tar.gz"
      sha256 "59ae54c066d66520ae8806586e1964422e5df397ec53848522a62afcba9d6a3f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.116/hoist-0.1.116-linux-x86_64.tar.gz"
      sha256 "4c1228451c876065dd90d988ac3b6877cc48c4d17e9707c78408ffebca68cebe"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
