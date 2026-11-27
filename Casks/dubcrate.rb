cask "dubcrate" do
  arch arm: "arm", intel: "intel"

  version "0.1.0"
  sha256 arm:   "6374ed29b14353623a63107a3452f66c682be906ca3358a75c2f36cb42f28432",
         intel: "c14e5797d43b45332042742bc9572a189668c3249c2d6a641168b43408348927"

  url "https://github.com/martincurkovic/Dubcrate/releases/download/v#{version}/Dubcrate-macos-#{arch}.dmg"
  name "Dubcrate"
  desc "Plan and burn audio and MP3 CDs for older CDJs from a DJ library"
  homepage "https://github.com/martincurkovic/Dubcrate"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Dubcrate.app"

  caveats <<~EOS
    Dubcrate is not code-signed or notarized by Apple, since it's a free,
    single-maintainer open-source project. macOS Gatekeeper will block it on
    first launch. To open it:

      1. Try to launch Dubcrate from Applications (it will be blocked)
      2. Open System Settings > Privacy & Security
      3. Scroll down and click "Open Anyway" next to the Dubcrate message
      4. Confirm with your password or Touch ID

    Or skip the prompt by clearing macOS's quarantine flag from Terminal:

      xattr -dr com.apple.quarantine /Applications/Dubcrate.app

    It needs macOS 14 or newer, and a CD burner to burn discs.

    See https://github.com/martincurkovic/Dubcrate#download--install for details.
  EOS
end
