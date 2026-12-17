# frozen_string_literal: true

cask "jeeva-studio" do
  version "1.59.0,20261117"
  sha256 "baa9f7b16a89826fd2020ac8f9a1a6376633513329fa1d31a6e597d17886f6b6"

  url "https://downloads.jeeva.io/releases/v1.59.0-app/Jeeva-v1.59.0-app-arm64.dmg",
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
