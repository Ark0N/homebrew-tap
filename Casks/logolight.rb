cask "logolight" do
  version "1.4.1"
  sha256 "b1894f618285e276e05f95bd8d6cf32055840f8ac603c29e20467c7d0b734304"

  url "https://github.com/Ark0N/LogoLight/releases/download/v#{version}/LogoLight-#{version}.zip",
      verified: "github.com/Ark0N/LogoLight/"
  name "LogoLight"
  desc "Control the glowing Apple logo on MacBook Pro with PROLED XDR Display"
  homepage "https://logolight.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "LogoLight.app"

  uninstall quit: "app.logolight.LogoLight"

  # The sudoers rule exists only if "Disable Password" was checked in LogoLight's menu.
  zap delete: "/private/etc/sudoers.d/logolight",
      trash:  [
        "~/Library/Application Scripts/app.logolight.LogoLight.Controls",
        "~/Library/Containers/app.logolight.LogoLight.Controls",
        "~/Library/Preferences/app.logolight.LogoLight.plist",
      ]
end
