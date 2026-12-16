class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.109"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.109/hoist-0.1.109-macos-universal.tar.gz"
    sha256 "7222c0b716998f572c569c97fd2e9d7d47da5f82375fc9eab893963038f52f8e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.109/hoist-0.1.109-linux-arm64.tar.gz"
      sha256 "71d3c4151f4daf7f207e35ce308d12a4f03515112875471cd60a838ca8d257a8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.109/hoist-0.1.109-linux-x86_64.tar.gz"
      sha256 "7f0ddb787329ecefbf9e2ac835592d336b32f63e6dd8d215abe0085a1848420f"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
