class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.101"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.101/hoist-0.1.101-macos-universal.tar.gz"
    sha256 "93189bc0cc165e3db0cfe3d1d994210df6dff3d4ad8895f5aba390200745b9be"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.101/hoist-0.1.101-linux-arm64.tar.gz"
      sha256 "5ddf72e5db9d01d24daec402c0cd809774c9c1872df99bbb29392bdeb2a7aa5f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.101/hoist-0.1.101-linux-x86_64.tar.gz"
      sha256 "a0cbe9678fb7dd462b84060882f8b78e01d27f99ec8614d637df9270b00cee26"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
