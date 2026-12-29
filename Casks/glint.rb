cask "glint" do
  version "0.5.0"
  sha256 "c009241ef0a828e5b993587b59ae22a2290a4bc6479c77e3f5cfbab8ce4cb3d9"

  url "https://github.com/brentc22/glint/releases/download/v#{version}/Glint.zip"
  name "Glint"
  desc "Screenshot tool that hides emails, IBANs, card numbers and API keys"
  homepage "https://github.com/brentc22/glint"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Glint.app"

  zap trash: "~/Library/Preferences/com.brentc22.Glint.plist"

  caveats <<~EOS
    Glint is self-signed and not notarised by Apple, so macOS will refuse to open
    it until the quarantine flag is cleared. After installing, run once:
      xattr -dr com.apple.quarantine /Applications/Glint.app

    On the first capture, allow Screen Recording in System Settings.
  EOS
end
