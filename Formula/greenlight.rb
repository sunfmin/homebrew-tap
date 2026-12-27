class Greenlight < Formula
  # audience: agent
  # agent-when: Use when a heavy build or test suite needs to wait for room on a shared machine or for a resource such as a device or license.
  desc "Queues heavy commands until the machine and shared resources have room"
  homepage "https://github.com/sunfmin/greenlight"
  version "0.1.1"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/greenlight-v0.1.1/greenlight-0.1.1-macos-arm64.tar.gz"
    sha256 "9f597d51b54abf8232d25d935b2cb9b4c029241d1dbf79b8766535a0d27db391"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/greenlight/releases/download/v0.1.1/greenlight-0.1.1-linux-arm64.tar.gz"
      sha256 "38e95b55cf1d6f4373c62f0362397afc9b342c3a7969497ef5427b2338a7e968"
    end
    on_intel do
      url "https://github.com/sunfmin/greenlight/releases/download/v0.1.1/greenlight-0.1.1-linux-x86_64.tar.gz"
      sha256 "ce3559e9f6e5a56498476dbb3e5ac9c0702a72252d4ba85357d2cd8fd3dda552"
    end
  end

  def install
    bin.install "greenlight"
  end

  test do
    assert_equal "greenlight #{version}", shell_output("#{bin}/greenlight --version").strip
  end
end
