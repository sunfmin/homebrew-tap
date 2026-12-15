class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.103"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.103/hoist-0.1.103-macos-universal.tar.gz"
    sha256 "2ddeb81b36155fa1fe4bd8c9653f73c0c89db9a73857fd663a6ee7e7905e5b4b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.103/hoist-0.1.103-linux-arm64.tar.gz"
      sha256 "72f52801640371b774a653f62cc4d3387ea8d787d80214edbb1471db2533e3b5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.103/hoist-0.1.103-linux-x86_64.tar.gz"
      sha256 "91cf5a9bf1b81963b710ede8bc9b336b3e6383b98aa381ed910a3a941445ad45"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
