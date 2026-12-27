# frozen_string_literal: true

cask "jeeva-studio" do
  version "1.62.0,20261117"
  sha256 "b3305a480f8fa68ead007869d11bedd73758dce6e513bbfb4357512d5243b30b"

  url "https://downloads.jeeva.io/releases/v1.62.0-app/Jeeva-v1.62.0-app-arm64.dmg",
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
