# frozen_string_literal: true

cask "jeeva-studio" do
  version "1.58.0,20261117"
  sha256 "5d703095df58024cd059f51d1d264235c0e37762fbc583b7b67738f4e8024145"

  url "https://downloads.jeeva.io/releases/v1.58.0-app/Jeeva-v1.58.0-app-arm64.dmg",
      header: "@#{Dir.home}/.config/jeeva/download-header"
  name "Jeeva Studio"
  desc "Native workspace for coding agents"
  homepage "https://jeeva.io/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  conflicts_with cask: ["jeeva-studio-bundled", "jeeva-studio-complete"]

  app "Jeeva Studio.app"
  binary "#{appdir}/Jeeva Studio.app/Contents/Helpers/jeeva", target: "jeeva"
end
