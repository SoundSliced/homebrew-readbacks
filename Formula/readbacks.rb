class Readbacks < Formula
  desc "Local-first aviation recording investigation workbench"
  homepage "https://soundsliced.com/readbacks/"
  version "0.5.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SoundSliced/readbacks-releases/releases/download/v0.5.0/Readbacks-0.5.0-macos-arm64.tar.gz"
      sha256 "fc6dba7d8b89eba056bc4721d3327b338e61af3df33d247810e10fbee28a7bab"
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
