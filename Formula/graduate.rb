class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.119"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.119/graduate-0.1.119-macos-universal.tar.gz"
    sha256 "2eaa06fc023f9da0d3de083370386adbf39a4ab76c4c342c2985c4ecb42b4691"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.119/graduate-0.1.119-linux-arm64.tar.gz"
      sha256 "9c282b69a61c197f48beadce305d1c4b336110a34140e798bba261888b460dae"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.119/graduate-0.1.119-linux-x86_64.tar.gz"
      sha256 "778e3ec45a4026ce4e50b9c65a9ea7412a296125cd2c9c1cf8e929d8360469ec"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
