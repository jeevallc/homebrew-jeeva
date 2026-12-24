# frozen_string_literal: true

cask "jeeva-studio" do
  version "1.60.0,20261117"
  sha256 "064d1f6255a226fc0151ae7853aa560330ad8010fbbd7763c4f02d321f15991d"

  url "https://downloads.jeeva.io/releases/v1.60.0-app/Jeeva-v1.60.0-app-arm64.dmg",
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
