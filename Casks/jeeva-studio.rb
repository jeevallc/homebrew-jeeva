# frozen_string_literal: true

cask "jeeva-studio" do
  version "1.57.0,20261117"
  sha256 "6bec0eb458085338d2992b97c1b80a3c7a7267d929ba2062b43a2e115b8c31a2"

  url "https://downloads.jeeva.io/releases/v1.57.0-app/Jeeva-v1.57.0-app-arm64.dmg",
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
