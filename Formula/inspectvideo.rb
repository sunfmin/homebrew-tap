class Inspectvideo < Formula
  # audience: agent
  desc "Turns an online video into speech and on-screen text a model can answer from"
  homepage "https://github.com/sunfmin/inspectvideo"
  version "0.2.18"

  depends_on "ffmpeg"
  depends_on "llama.cpp"
  depends_on "whisper-cpp"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.18/inspectvideo-0.2.18-macos-arm64.tar.gz"
      sha256 "84e139d878c05d159f40e38ca0b30e9930d4264571f477c402cd58bb2df4bd70"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.18/inspectvideo-0.2.18-macos-x86_64.tar.gz"
      sha256 "cac5becaf91231047a5793984fd1b5e0827af0c91fc8573668ca937cb3228c38"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.18/inspectvideo-0.2.18-linux-arm64.tar.gz"
      sha256 "794281fb65a111bf0b3917cf5655ebc3769f158879bc87cadf312e6e3db73351"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.18/inspectvideo-0.2.18-linux-x86_64.tar.gz"
      sha256 "cf7b90d0581d54003fcea97414c572bc189491ea9e59915eebe552ae0d352a77"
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
