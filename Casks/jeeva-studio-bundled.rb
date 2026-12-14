# frozen_string_literal: true

cask "jeeva-studio-bundled" do
  version "1.11.0,20261018"
  sha256 "5bda38883a8cb70ce826e222483905844a18962d939df50442bda3a7f38578ed"

  url "https://downloads.jeeva.io/releases/v1.11.0-app/Jeeva-v1.11.0-app-studio-arm64.dmg",
      header: "@#{Dir.home}/.config/jeeva/download-header"
  name "Jeeva Studio (Bundled Video Tools)"
  desc "Native workspace for coding agents with bundled video tools"
  homepage "https://jeeva.io/"

  # From 1.12 the app is slim and its video tools come in the dependencies pack: install
  # jeeva-dependencies, which brings jeeva-studio with it.
  deprecate! date: "2026-11-16", because: :discontinued, replacement_cask: "jeeva-dependencies"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  conflicts_with cask: ["jeeva-studio", "jeeva-studio-complete"]

  app "Jeeva Studio.app"
  binary "#{appdir}/Jeeva Studio.app/Contents/Helpers/jeeva", target: "jeeva"
end
