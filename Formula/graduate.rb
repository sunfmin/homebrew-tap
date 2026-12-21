class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo (a prototype someone built to show an idea) is being taken to a production product, to pin the demo, inventory what it does with evidence, and account for each item in the product: taken over, dropped by a decision, or owed by an issue.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.116"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.116/graduate-0.1.116-macos-universal.tar.gz"
    sha256 "d84fd8686cf43cdfbcd1ca44f5287fba48560dbe0828da48c7f45508fffe3898"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.116/graduate-0.1.116-linux-arm64.tar.gz"
      sha256 "5ebb88d26e51ccf0eec160c198957bc78006a88037813cabb6c3edb5bcdf846d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.116/graduate-0.1.116-linux-x86_64.tar.gz"
      sha256 "a6bd0a6ee7c85a84be5176b2ed89b49fd1df82cd981fc7763dd03011c96c1a5e"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
