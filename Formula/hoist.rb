class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.118"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.118/hoist-0.1.118-macos-universal.tar.gz"
    sha256 "239ce8a90ef4ef1cb7361e7a24f32f099488ab0beb587539cee69fcd9a92a902"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.118/hoist-0.1.118-linux-arm64.tar.gz"
      sha256 "ff2a69f8a08716d62031348ba5c5482ef634dfd2461132a51c5fa462ef194f70"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.118/hoist-0.1.118-linux-x86_64.tar.gz"
      sha256 "ea626cf6daa4f9504684728f4b3b775150d58bcebeb565f95b8d5bbf35f390b5"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
