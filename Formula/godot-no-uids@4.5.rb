class GodotNoUidsAT45 < Formula
  desc "Godot Engine with UID generation disabled by default (pinned to 4.5)"
  homepage "https://github.com/rafaismyname/godot-no-uids"
  url "https://github.com/rafaismyname/godot-no-uids/releases/download/4.5-stable-nouid/godot-4.5-stable-nouid-Linux"
  sha256 "f522e6567c357d8c96376d9a8cb2b32ce5ed5a8678b1e9685f99eaa2ef6c2a63"
  license "MIT"

  livecheck do
    skip "Pinned version, not auto-updated"
  end

  keg_only :versioned_formula

  def install
    bin.install "godot-4.5-stable-nouid-Linux" => "godot-no-uids@4.5"
    chmod "+x", bin/"godot-no-uids@4.5"
  end

  test do
    system bin/"godot-no-uids@4.5", "--version"
  end
end
