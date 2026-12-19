class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.114"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.114/hoist-0.1.114-macos-universal.tar.gz"
    sha256 "6039d25dd91e86f5dc99a1123663200cfdd2119c9795810f1ccbe9452775a707"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.114/hoist-0.1.114-linux-arm64.tar.gz"
      sha256 "644957a860b058bc8d8ab01535d0cbb3261dc032511f388b3ea216183cf96afe"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.114/hoist-0.1.114-linux-x86_64.tar.gz"
      sha256 "9d716da65f16d83e363119f944b76fd83b2858766d12d25146f9e4826f407128"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
