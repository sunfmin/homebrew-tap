class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.120"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.120/hoist-0.1.120-macos-universal.tar.gz"
    sha256 "1192b838d63b142b1c7ab6cd3d2bb8c03edc9894464791a1290f633ff241380a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.120/hoist-0.1.120-linux-arm64.tar.gz"
      sha256 "f5553f34d1b4f4ff5298103138fb322a92af1af60e15f1fe3c7cada511ea4301"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.120/hoist-0.1.120-linux-x86_64.tar.gz"
      sha256 "64b37fc98b04a37d7ea075c311a2a6d73a336d91b88d0995bb61223e0f4f5bbd"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
