# frozen_string_literal: true

cask "jeeva-studio" do
  version "1.64.0,20261117"
  sha256 "3602af68e3ed43f89b63c7b3da5a313d195cc1e291406d00ee948a68057ee506"

  url "https://downloads.jeeva.io/releases/v1.64.0-app/Jeeva-v1.64.0-app-arm64.dmg",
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
