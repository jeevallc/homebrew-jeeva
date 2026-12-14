# Run with HOMEBREW_DEVELOPER=1 brew ruby tests/licence_postflight.rb
require "cask/cask_loader"

%w[jeeva-studio jeeva-studio-bundled].each do |name|
  source = File.read(File.expand_path("../Casks/#{name}.rb", __dir__))
  cask = Cask::CaskLoader::FromContentLoader.new(source).load(config: nil)
  sibling = name == "jeeva-studio" ? "jeeva-studio-bundled" : "jeeva-studio"
  raise "variant conflict missing" unless cask.conflicts_with[:cask].include?(sibling)
  raise "upgrade not offered" unless Version.new(cask.version) > Version.new("1.8.0,20261018")
  raise "auth missing" unless cask.url.specs[:headers] == ["@#{Dir.home}/.config/jeeva/download-header"]
  # Neither variant may run code that writes a licence during install, upgrade or reinstall.
  kinds = cask.artifacts.map { |a| a.class.name.split("::").last }.sort
  raise "#{name} must only install the app and CLI, got #{kinds}" unless kinds == %w[App Binary]
  raise "#{name} still carries a licence" if source.match?(/licen[cs]e|org[.]toml|writable_paths/i)
  puts "#{name} preserves the user's configuration and licence"
end
