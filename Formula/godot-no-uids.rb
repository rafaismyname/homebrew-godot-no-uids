class GodotNoUids < Formula
  desc "Godot Engine with UID generation disabled by default"
  homepage "https://github.com/rafaismyname/godot-no-uids"
  url "https://github.com/rafaismyname/godot-no-uids/releases/download/4.8-stable-nouid/godot-4.8-stable-nouid-Linux"
  sha256 "cbb4f34ee6e0cef54c5b097175d7eb672db941571a8029f66b292d412f45d5ec"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "godot-4.8-stable-nouid-Linux" => "godot-no-uids"
    chmod "+x", bin/"godot-no-uids"
  end

  test do
    system bin/"godot-no-uids", "--version"
  end
end
