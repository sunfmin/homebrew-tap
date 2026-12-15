class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.102"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.102/hoist-0.1.102-macos-universal.tar.gz"
    sha256 "5c14ddb4c98cb521d79884ad29881aa0e2366d4ddb4aa42b977f9864f3f1d055"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.102/hoist-0.1.102-linux-arm64.tar.gz"
      sha256 "8c97e144902caa38a76b013da5ae2716010bd4c450d41d4a5ddf1fbd9e4da53f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.102/hoist-0.1.102-linux-x86_64.tar.gz"
      sha256 "de4dcd87c4ce94073b1bda6951f448ac55a92d8ed1f0b4675323b7f8f83b06b2"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
