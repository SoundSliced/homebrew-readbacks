cask "readbacks" do
  version "0.8.0"
  sha256 "75830c1c9ae33c319eeba4643dc22b8615f1d912c65dd932e197692a7c042968"

  url "https://github.com/SoundSliced/readbacks-releases/releases/download/v0.8.0/Readbacks-0.8.0-macos-arm64.tar.gz"
  name "Readbacks"
  desc "Local-first aviation recording investigation workbench"
  homepage "https://soundsliced.com/readbacks/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Readbacks.app"

  uninstall quit: "com.soundsliced.readbacks"

  # The build is unsigned and not notarized; clear the download quarantine so the first launch is not blocked.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "/Applications/Readbacks.app"], must_succeed: false
  end
end
