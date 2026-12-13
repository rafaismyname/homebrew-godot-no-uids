cask "godot-no-uids" do
  version "4.8"
  sha256 "b53a69d79c5687d4571390c1fccfa9bed6eb64d04c69f5cc552da32b6598693f"

  url "https://github.com/rafaismyname/godot-no-uids/releases/download/#{version}-stable-nouid/godot.macos.editor.zip"
  name "Godot Engine (No UID)"
  desc "Game engine with UID generation disabled by default"
  homepage "https://github.com/rafaismyname/godot-no-uids"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "godot"
  depends_on :macos

  app "Godot.app"
  binary "#{appdir}/Godot.app/Contents/MacOS/Godot", target: "godot"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Godot.app"]
  end

  zap trash: [
    "~/Library/Application Support/Godot",
    "~/Library/Caches/Godot",
    "~/Library/Saved Application State/org.godotengine.godot.savedState",
  ]
end
