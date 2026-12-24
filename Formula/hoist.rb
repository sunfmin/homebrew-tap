class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.122"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.122/hoist-0.1.122-macos-universal.tar.gz"
    sha256 "969a73f687dccfbc2e629f3bdd49c2d9516ac53733849e9dcc5f2950a3488fd1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.122/hoist-0.1.122-linux-arm64.tar.gz"
      sha256 "4e04eeb7974436a8f1079bfc341dd4470b1fe332a45536dc9f1b31a8a91274fd"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.122/hoist-0.1.122-linux-x86_64.tar.gz"
      sha256 "391cb4bf602801e3b2953726a9ee61aa718a84aecec1b40befc39a27aeaba4e4"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
