# frozen_string_literal: true

cask "jeeva-studio" do
  version "1.62.3,20261117"
  sha256 "a9d66d133e59d1e2c21e168e00200074c52aabaaf8a7f211af690ee967150ea2"

  url "https://downloads.jeeva.io/releases/v1.62.3-app/Jeeva-v1.62.3-app-arm64.dmg",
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
