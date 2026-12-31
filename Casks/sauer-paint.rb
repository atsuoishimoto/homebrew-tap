# このファイルは SauerPaint のリリースのたびに作り直される。直すときは SauerPaint の build/cask.sh を変える
cask "sauer-paint" do
  version "0.10.0"
  sha256 "e0452406acde1012c6ca9726fe8ebe33ff42a94f039e8beab89ddbe19ab1d83d"

  url "https://github.com/atsuoishimoto/SauerPaint/releases/download/v#{version}/Sauer-Paint-#{version}-mac-arm64.zip"
  name "Sauer Paint"
  desc "Image editor for annotating screenshots"
  homepage "https://github.com/atsuoishimoto/SauerPaint"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Sauer Paint-darwin-arm64/Sauer Paint.app"

  uninstall quit: "io.github.atsuoishimoto.sauerpaint"

  zap trash: [
    "~/Library/Application Support/Sauer Paint",
    "~/Library/Caches/Sauer Paint",
    "~/Library/Preferences/io.github.atsuoishimoto.sauerpaint.plist",
    "~/Library/Saved Application State/io.github.atsuoishimoto.sauerpaint.savedState",
  ]
end
