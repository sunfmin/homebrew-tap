class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.106"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.106/hoist-0.1.106-macos-universal.tar.gz"
    sha256 "86329a3baa06e64ad665536aa47d5802e726d8bf4430827bc4333caff8cc8cf0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.106/hoist-0.1.106-linux-arm64.tar.gz"
      sha256 "acb5dacb0e475d6241c707fe2f577975a96c6a029edd71dad8cee04f737bd4e7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.106/hoist-0.1.106-linux-x86_64.tar.gz"
      sha256 "be4596f88090886456b2b08dbf98943dc7f1b62911ae92f32e855d0bec711309"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
