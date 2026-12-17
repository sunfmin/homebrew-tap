class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.112"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.112/hoist-0.1.112-macos-universal.tar.gz"
    sha256 "c2cf226f6126e34a2a87928c7ee8e13ef05607681bb2f9edc2edd1139166ca90"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.112/hoist-0.1.112-linux-arm64.tar.gz"
      sha256 "ccdcf0e74f302bb4823e23fbeb01af92ec445032d1370acc64e4d6eff069222e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.112/hoist-0.1.112-linux-x86_64.tar.gz"
      sha256 "0a4b041eb6586c79e40f760c34377db9828c36f26a55c3cf9d618d9c4be80af3"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
