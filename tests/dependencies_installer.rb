# Run with HOMEBREW_DEVELOPER=1 brew ruby tests/dependencies_installer.rb
# Installs nothing: a stand-in takes the place of `jeeva`, in a folder of its own.
require "cask/cask_loader"
require "tmpdir"

source = File.read(File.expand_path("../Casks/jeeva-dependencies.rb", __dir__))
raise "a flight block Homebrew has deprecated" if source.match?(/^\s*(uninstall_)?(pre|post)flight do/)

Dir.mktmpdir("jeeva-dependencies-test") do |dir|
  image = "#{dir}/try.dmg"
  FileUtils.mkdir "#{dir}/content"
  File.write("#{dir}/content/file", "here")
  system("/usr/bin/hdiutil", "create", "-quiet", "-fs", "HFS+", "-srcfolder", "#{dir}/content", image) || raise("no image")
  File.write("#{dir}/jeeva", <<~SH)
    #!/bin/bash
    set -e
    printf '%s\\n' "$HOME" "$@" > "#{dir}/given"
    /usr/bin/hdiutil attach -quiet -readonly -nobrowse -mountpoint "#{dir}/mount" "#{image}"
    cp "#{dir}/mount/file" "#{dir}/read"
    /usr/bin/hdiutil detach -quiet "#{dir}/mount"
  SH
  FileUtils.chmod "+x", "#{dir}/jeeva"

  stood_in = source.sub('"#{HOMEBREW_PREFIX}/bin/jeeva"', "\"#{dir}/jeeva\"")
  raise "the cask no longer runs Homebrew's jeeva" if stood_in == source

  cask = Cask::CaskLoader::FromContentLoader.new(stood_in).load(config: nil)
  kinds = cask.artifacts.map { |a| a.class.name.split("::").last }
  raise "expected one installer, got #{kinds}" unless kinds == %w[Installer]

  cask.artifacts.first.install_phase
  given = File.readlines("#{dir}/given", chomp: true)
  file = "#{cask.staged_path}/Jeeva-dependencies-#{cask.version}-arm64.dmg"
  expected = [Dir.home, "dependencies", "--install", "--from", file]
  raise "jeeva was given #{given}, not #{expected}" unless given == expected
  raise "the disk image was not opened" unless File.read("#{dir}/read") == "here"

  # An installer that fails fails the install.
  File.write("#{dir}/jeeva", "#!/bin/bash\nexit 1\n")
  failed = begin
    cask.artifacts.first.install_phase
    false
  rescue ErrorDuringExecution
    true
  end
  raise "a failed install passed" unless failed
end
puts "jeeva-dependencies hands Jeeva the pack's file outside the step sandbox"
