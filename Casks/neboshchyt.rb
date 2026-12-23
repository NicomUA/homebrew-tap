cask 'neboshchyt' do
  version '0.3.6'
  sha256 '86698bf005c029492fb42b9315c7895217da10777f7a6fe459a74793bf80a247'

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
