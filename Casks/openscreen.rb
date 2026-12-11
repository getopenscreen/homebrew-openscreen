cask "openscreen" do
  version "2.5.0"

  on_arm do
    sha256 "bd96b430ad4404566d26e7bc66ade6cfbff94be4fe11b262e4ba9f825164c0ad"

    url "https://github.com/getopenscreen/openscreen/releases/download/v#{version}/Openscreen-macOS-Apple-Silicon-2.5.0.dmg"
  end
  on_intel do
    sha256 "29c1acbebacb72b40f93ac640b284b07bc32eb6f31268895a0153049cdcfc5e6"

    url "https://github.com/getopenscreen/openscreen/releases/download/v#{version}/Openscreen-macOS-Intel-2.5.0.dmg"
  end

  name "Openscreen"
  desc "Screen recorder and video editor"
  homepage "https://github.com/getopenscreen/openscreen"

  auto_updates false
  depends_on macos: :ventura

  app "Openscreen.app"

  zap trash: [
    "~/Library/Application Support/Openscreen",
    "~/Library/Caches/com.etiennelescot.openscreen",
    "~/Library/Logs/Openscreen",
    "~/Library/Preferences/com.etiennelescot.openscreen.plist",
    "~/Library/Saved Application State/com.etiennelescot.openscreen.savedState",
  ]
end
