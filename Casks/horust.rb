# Rendered from the verified DMG by scripts/release.py.
cask "horust" do
  version "0.3.1"
  sha256 "4f4efb712546e44c27a3244f90d293628234d33b9e8b8f8b98cf38925a7365fc"

  url "https://github.com/KISHORADEAN/Horust/releases/download/v#{version}/Horust-macos-universal.dmg"
  name "Horust"
  desc "Desktop manga reader and local MCP server"
  homepage "https://github.com/KISHORADEAN/Horust"
  depends_on macos: :big_sur

  app "Horust.app"
  binary "#{appdir}/Horust.app/Contents/MacOS/horust", target: "horust"
  binary "#{appdir}/Horust.app/Contents/MacOS/horust-mcp"

  caveats "The app uses ad hoc signing. Apple has not notarized this build."
end
