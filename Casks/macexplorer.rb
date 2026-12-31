cask "macexplorer" do
  version "0.6.0"
  sha256 "d4307008f256340cc9a94f72680b0fb3f885fa83b1a67844b640fcc95900cd5c"

  url "https://github.com/EdwardSkrobala/MacExplorer/releases/download/v#{version}/MacExplorer-#{version}-arm64.zip"
  name "MacExplorer"
  desc "Windows Explorer-style file manager with Finder's native look"
  homepage "https://github.com/EdwardSkrobala/MacExplorer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "MacExplorer.app"

  zap trash: [
    "~/Library/Application Support/MacExplorer",
    "~/Library/Preferences/local.explorer.app.plist",
    "~/Library/Saved Application State/local.explorer.app.savedState",
  ]

  caveats <<~EOS
    MacExplorer is not notarized by Apple, so macOS blocks the first launch.
    Allow it once with:
      xattr -dr com.apple.quarantine "#{appdir}/MacExplorer.app"
    or open it, then use System Settings > Privacy & Security > Open Anyway.
  EOS
end
