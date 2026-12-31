cask 'neboshchyt' do
  version '0.5.8'
  sha256 '7f90af23f9d57c29a689e7e41fe8e546a62054621e3d1daa2f848340c9e3094a'

  # The release ships an Apple Silicon binary only.
  depends_on arch: :arm64

  url "https://github.com/NicomUA/neboshchyt/releases/download/v#{version}/skyshield-game-macos.zip"
  name 'Sky Shield'
  name 'НЕБОЩИТ'
  desc 'Radar-themed number-guessing game with desktop and terminal interfaces'
  homepage 'https://github.com/NicomUA/neboshchyt'

  app 'Sky Shield.app'
  binary "#{appdir}/Sky Shield.app/Contents/MacOS/skyshield-game", target: 'skyshield-game'

  caveats <<~EOS
    This build is not signed or notarized, so macOS Gatekeeper may block the
    first launch. If that happens, clear the quarantine flag and retry:
      xattr -dr com.apple.quarantine "/Applications/Sky Shield.app"
  EOS
end
