class Graduate < Formula
  # audience: agent
  # agent-when: Use when a demo is being taken to production: pin it, list what it does with evidence, account for each item in the product.
  desc "Takes a demo to production, accounting for everything it does with evidence"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.121"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.121/graduate-0.1.121-macos-universal.tar.gz"
    sha256 "4c823f28ebfb907b2985732ca79f120854664bc260926a9cf124b30ed64835d9"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.121/graduate-0.1.121-linux-arm64.tar.gz"
      sha256 "ef56ddb48f727f2709a07dbf696cf809625aa11a67f01d943e998b92b25b8c36"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.121/graduate-0.1.121-linux-x86_64.tar.gz"
      sha256 "7591fdcd1193cc79ebdb7d0b90257ad2074bb82d86ffa977132b3c04796c8719"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
