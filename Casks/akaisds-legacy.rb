cask "akaisds-legacy" do
  arch arm: "arm", intel: "intel"

  # Placeholders until the first release with a legacy build (1.4.2): the AKAISDS repo's
  # publish workflow rewrites version and both sha256 lines on every release.
  version "1.4.3"
  sha256 arm:   "677475fab784cb7608eeb1450d027810375e4a646cbe15932f65f4a200e49e71",
         intel: "097d3dd08ee0e6a5f766f4fd9231139ff575d926bfe60c982475dcdf56439766"

  url "https://github.com/martincurkovic/AKAISDS/releases/download/v#{version}/AKAISDS-macos-#{arch}-legacy.dmg"
  name "AKAISDS (legacy)"
  desc "MIDI Sample Dump Standard transfer tool and editor for samplers"
  homepage "https://github.com/martincurkovic/AKAISDS"

  livecheck do
    url :url
    strategy :github_latest
  end

  # the same AKAISDS.app as the akaisds cask, built on an older Qt
  conflicts_with cask: "martincurkovic/tap/akaisds"
  depends_on macos: :monterey

  app "AKAISDS.app"

  caveats <<~EOS
    This is the AKAISDS build for macOS 12 (Monterey) and later, made with an
    older Qt. On macOS 13 or later the regular one is the better first choice:
    brew install --cask martincurkovic/tap/akaisds
    Use this one if that doesn't run on your Mac.

    AKAISDS is not code-signed or notarized by Apple, since it's a free,
    single-maintainer open-source project. macOS Gatekeeper will block it on
    first launch. To open it:

      1. Try to launch AKAISDS from Applications (it will be blocked)
      2. Open System Settings > Privacy & Security
      3. Scroll down and click "Open Anyway" next to the AKAISDS message
      4. Confirm with your password or Touch ID

    Or skip the prompt by clearing macOS's quarantine flag from Terminal:

      xattr -dr com.apple.quarantine /Applications/AKAISDS.app

    See https://github.com/martincurkovic/AKAISDS#disclaimer for details.
  EOS
end
