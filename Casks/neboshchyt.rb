cask 'neboshchyt' do
  version '0.6.1'
  sha256 'a3c759ffd756d6df49a630bcc88922aa1cffba9b08f40c3f6ad29b7d480321d2'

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
