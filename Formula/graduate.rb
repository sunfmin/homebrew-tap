class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.109"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.109/graduate-0.1.109-macos-universal.tar.gz"
    sha256 "3b690e8551c478b2b993fee8217c5be6d7f28e066cb691ef29727f4e62cc37eb"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.109/graduate-0.1.109-linux-arm64.tar.gz"
      sha256 "0184de9478a8b5c2628f76d4827b7ee8728aa17cfc61981d502bb7deb3a37436"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.109/graduate-0.1.109-linux-x86_64.tar.gz"
      sha256 "ae0f29f08b4e984238cd6a6e213ae5a3b0b04b41d4c7bde0b3a6d943c8cc903d"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
