cask "synth-desktop" do
  version "0.2.5"
  sha256 "3b49557a50f25f5c9d7949ff9631a38d807d28ef902c3c931b81e65dd367fc21"

  url "https://github.com/synth-sh/desktop/releases/download/v#{version}/synth-desktop-#{version}-macos-arm64.zip"
  name "Synth"
  desc "Native macOS client for the Synth coding agent"
  homepage "https://github.com/synth-sh/desktop"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Synth.app"
end
