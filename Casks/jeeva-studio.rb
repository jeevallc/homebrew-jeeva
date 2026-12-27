# frozen_string_literal: true

cask "jeeva-studio" do
  version "1.61.1,20261117"
  sha256 "b094ca652333d2c85304d22a7c5b27d8dfd80c44d85b60d7c42361ebe59f92a5"

  url "https://downloads.jeeva.io/releases/v1.61.1-app/Jeeva-v1.61.1-app-arm64.dmg",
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
