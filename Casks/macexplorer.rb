cask "macexplorer" do
  version "0.3.0"
  sha256 "c964002b7c030fae9fa48fdfe9868fea39285a33973b5d22ce49161a05fe7971"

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
