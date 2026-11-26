cask "akaiutil-gui" do
  arch arm: "arm", intel: "intel"

  version "0.4.0"
  sha256 arm:   "d9b9f622cdb378119e0d19bd4866c7559b5041f89103f235bdfd935f0a3f9256",
         intel: "dc8d0e9a889bce92d4fbef979149e9fc871c3beb56feb1e65abbfc5fe10d8d84"

  url "https://github.com/martincurkovic/akaiutil-gui/releases/download/v#{version}/akaiutil-GUI-macos-#{arch}.dmg"
  name "akaiutil-GUI"
  desc "GUI for browsing and editing Akai S900/S1000/S3000 sampler disk images"
  homepage "https://github.com/martincurkovic/akaiutil-gui"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "akaiutil-GUI.app"

  caveats <<~EOS
    akaiutil-GUI is not code-signed or notarized by Apple, since it's a free,
    single-maintainer open-source project. macOS Gatekeeper will block it on
    first launch. To open it:

      1. Try to launch akaiutil-GUI from Applications (it will be blocked)
      2. Open System Settings > Privacy & Security
      3. Scroll down and click "Open Anyway" next to the akaiutil-GUI message
      4. Confirm with your password or Touch ID

    Or skip the prompt by clearing macOS's quarantine flag from Terminal:

      xattr -dr com.apple.quarantine /Applications/akaiutil-GUI.app

    It needs macOS 14.4 or newer.

    See https://github.com/martincurkovic/akaiutil-gui#download--installation for details.
  EOS
end
