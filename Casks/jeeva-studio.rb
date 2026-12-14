# frozen_string_literal: true

cask "jeeva-studio" do
  version "1.56.0,20261117"
  sha256 "c6a5d2a7c2fa519e7613dbc44f2f6f7a9a635f998ffefbd80d0d3478585d40c3"

  url "https://downloads.jeeva.io/releases/v1.56.0-app/Jeeva-v1.56.0-app-arm64.dmg",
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
