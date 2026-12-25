class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.124"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.124/hoist-0.1.124-macos-universal.tar.gz"
    sha256 "f4b81abe570552973161d035c03a1c5dcd0d1debf9184dbf439579098bae96a2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.124/hoist-0.1.124-linux-arm64.tar.gz"
      sha256 "380a4df2963e76fb5e359302281b362162870b3119b87465be75db4724338ee8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.124/hoist-0.1.124-linux-x86_64.tar.gz"
      sha256 "c8ef6626be3d11f57a7d666c6e6b60a867168028e5f251143d06a0211e0b8793"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
