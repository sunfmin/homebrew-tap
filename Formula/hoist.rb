class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.121"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.121/hoist-0.1.121-macos-universal.tar.gz"
    sha256 "7e940ed7baa9fbb376939633bfbb03250287d8cf9eb046a83a62b81e59516366"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.121/hoist-0.1.121-linux-arm64.tar.gz"
      sha256 "584a51b421d1d06a72678fc07acdeadbda0ea4827e42d46fd893f11348bbb257"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.121/hoist-0.1.121-linux-x86_64.tar.gz"
      sha256 "140f217e925d878dccde86c378b693c1fddcc46cf3099168ac4bdac326e4c44f"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
