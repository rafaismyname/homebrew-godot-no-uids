cask "godot-no-uids@4.5" do
  version "4.5"
  sha256 "6b66f92a6645e2d06569acf4bf8a9ad9c99bfdf693066d9a2a51b8e83c6bd33d"

  url "https://github.com/rafaismyname/godot-no-uids/releases/download/#{version}-stable-nouid/godot.macos.editor.zip"
  name "Godot Engine (No UID)"
  desc "Game engine with UID generation disabled by default (pinned to 4.5)"
  homepage "https://github.com/rafaismyname/godot-no-uids"

  livecheck do
    skip "Pinned version, not auto-updated"
  end

  depends_on :macos

  app "Godot.app", target: "Godot-No-UID-4.5.app"
  binary "#{appdir}/Godot-No-UID-4.5.app/Contents/MacOS/Godot", target: "godot-no-uids@4.5"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Godot-No-UID-4.5.app"]
  end

  zap trash: [
    "~/Library/Application Support/Godot",
    "~/Library/Caches/Godot",
    "~/Library/Saved Application State/org.godotengine.godot.savedState",
  ]
end
