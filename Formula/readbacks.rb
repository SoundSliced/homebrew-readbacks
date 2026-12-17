class Readbacks < Formula
  desc "Local-first aviation recording investigation workbench"
  homepage "https://readbacks.pages.dev/"
  version "0.4.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://readbacks.pages.dev/downloads/releases/0.4.0/Readbacks-0.4.0-macos-arm64.tar.gz"
      sha256 "15463f49f6c0afd3d403b518d42fe8564a1e718fc02e2f188498f811426ec92f"
    else
      raise "Readbacks requires an Apple Silicon Mac."
    end
  end

  def install
    prefix.install "Readbacks.app"
    (bin/"readbacks").write <<~EOS
      #!/bin/bash
      exec open -na "#{prefix}/Readbacks.app" --args "$@"
    EOS
    (bin/"readbacks").chmod 0755
  end

  def caveats
    <<~EOS
      Readbacks was installed as an application bundle at:
        #{prefix}/Readbacks.app

      Run the readbacks command to launch it without leaving a Terminal session open, or open
      Readbacks.app directly. Only open Readbacks: speech-helper and llama-helper are
      private helper binaries bundled inside the app and started automatically.

      Models are downloaded on demand inside the app (Parakeet ~464 MB; optional
      summary/VAD/diarization/CTC/live packs are separate). No manual model cache is
      required. This build is unsigned and not notarized.
    EOS
  end

  test do
    assert_predicate prefix/"Readbacks.app/Contents/MacOS/readbacks", :exist?
    assert_predicate prefix/"Readbacks.app/Contents/MacOS/speech-helper", :exist?
    assert_predicate prefix/"Readbacks.app/Contents/MacOS/llama-helper", :exist?
    assert_predicate bin/"readbacks", :exist?
  end
end
