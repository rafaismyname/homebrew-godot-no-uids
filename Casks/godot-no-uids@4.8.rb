cask "godot-no-uids@4.8" do
  version "4.8"
  sha256 "b53a69d79c5687d4571390c1fccfa9bed6eb64d04c69f5cc552da32b6598693f"

  url "https://github.com/rafaismyname/godot-no-uids/releases/download/#{version}-stable-nouid/godot.macos.editor.zip"
  name "Godot Engine (No UID)"
  desc "Game engine with UID generation disabled by default (pinned to 4.8)"
  homepage "https://github.com/rafaismyname/godot-no-uids"

  livecheck do
    skip "Pinned version, not auto-updated"
  end

  depends_on :macos

  app "Godot.app", target: "Godot-No-UID-4.8.app"
  binary "#{appdir}/Godot-No-UID-4.8.app/Contents/MacOS/Godot", target: "godot-no-uids@4.8"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Godot-No-UID-4.8.app"]
  end

  zap trash: [
    "~/Library/Application Support/Godot",
    "~/Library/Caches/Godot",
    "~/Library/Saved Application State/org.godotengine.godot.savedState",
  ]
end
