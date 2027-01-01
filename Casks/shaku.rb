cask "shaku" do
  version "0.1.1"
  sha256 "7005b3c89b5563b3c581fac1d311737bba97cdc4f6a5303a8abe8d03edb1292a"

  url "https://github.com/sql-hkr/shaku/releases/download/v#{version}/shaku-#{version}-macos-arm64.dmg"
  name "Shaku"
  desc "2D CAD program that reads and writes Jw_cad files"
  homepage "https://github.com/sql-hkr/shaku"

  depends_on arch: :arm64
  depends_on :macos

  app "Shaku.app"
  binary "#{appdir}/Shaku.app/Contents/MacOS/shaku"

  # No `quit` here: an update must not close a window with an unsaved drawing.

  zap trash: "~/Library/Application Support/shaku"

  caveats <<~EOS
    Shaku is not signed yet, so macOS blocks it the first time. Try to open it, then
    go to System Settings → Privacy & Security and choose Open Anyway.
  EOS
end
