class Readbacks < Formula
  desc "Local-first aviation recording investigation workbench"
  homepage "https://readbacks.pages.dev/"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://readbacks.pages.dev/downloads/releases/0.1.0/Readbacks-0.1.0-macos-arm64.tar.gz"
      sha256 "8e48859d8a3eb741444b12f2d9c965cf630bdf878ec3a14f7b4028340dee0805"
    else
      raise "Readbacks requires an Apple Silicon Mac."
    end
  end

  def install
    bin.install "readbacks"
    bin.install "speech-helper"
  end

  def caveats
    <<~EOS
      Readbacks needs the Parakeet TDT v2 Core ML speech pack (~464 MB).
      Place the pack under ~/Library/Application Support/com.soundsliced.readbacks/models/linked
      or set READBACKS_MODELS_DIR before launching. Automatic model downloads are not
      included in this build.
    EOS
  end

  test do
    assert_predicate bin/"readbacks", :exist?
    assert_predicate bin/"speech-helper", :exist?
  end
end
