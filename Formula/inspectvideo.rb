class Inspectvideo < Formula
  # audience: agent
  desc "Turns an online video into speech and on-screen text a model can answer from"
  homepage "https://github.com/sunfmin/inspectvideo"
  version "0.2.14"

  depends_on "ffmpeg"
  depends_on "llama.cpp"
  depends_on "whisper-cpp"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.14/inspectvideo-0.2.14-macos-arm64.tar.gz"
      sha256 "2c8615cd26608a6231abe0d4cbf2247b10d497e7142d00bf0e2da985a491979b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.14/inspectvideo-0.2.14-macos-x86_64.tar.gz"
      sha256 "6cf3de7717482a32fe1718433e9b06888fbbffdbba188afbb1762cef4037cbb9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.14/inspectvideo-0.2.14-linux-arm64.tar.gz"
      sha256 "bde8eea7c979f7fcc4cf0050cfb2ab5ae702f8b802a39b4d9593aa9e9264dbb6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.14/inspectvideo-0.2.14-linux-x86_64.tar.gz"
      sha256 "afb20bb8af52c1f51cbfbb9b330dc13c31b5c3a16ed166050b71d2e3a314d364"
    end
  end

  def install
    bin.install "inspectvideo"
  end

  def caveats
    <<~EOS
      inspectvideo downloads no model weights: each must be in the Hugging
      Face cache before a Video is processed, fetched once (~11GB) with
      `hf download`. Get the Hugging Face CLI, then run
        brew install hf
        inspectvideo doctor
      doctor names the exact `hf download <repo> <file>` line of every
      model that is missing.
    EOS
  end

  test do
    assert_equal "inspectvideo #{version}", shell_output("#{bin}/inspectvideo --version").strip
  end
end
