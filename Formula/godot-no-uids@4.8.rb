class GodotNoUidsAT48 < Formula
  desc "Godot Engine with UID generation disabled by default (pinned to 4.8)"
  homepage "https://github.com/rafaismyname/godot-no-uids"
  url "https://github.com/rafaismyname/godot-no-uids/releases/download/4.8-stable-nouid/godot-4.8-stable-nouid-Linux"
  sha256 "cbb4f34ee6e0cef54c5b097175d7eb672db941571a8029f66b292d412f45d5ec"
  license "MIT"

  livecheck do
    skip "Pinned version, not auto-updated"
  end

  keg_only :versioned_formula

  def install
    bin.install "godot-4.8-stable-nouid-Linux" => "godot-no-uids@4.8"
    chmod "+x", bin/"godot-no-uids@4.8"
  end

  test do
    system bin/"godot-no-uids@4.8", "--version"
  end
end
