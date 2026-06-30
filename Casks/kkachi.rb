cask "kkachi" do
  version "1.0"
  sha256 "251dbb29df818f380c50ebaab582198574101af20e4debfa847db8e77b98dc67"

  url "https://github.com/pepsizerosugar/Kkachi/releases/download/v#{version}/Kkachi-#{version}.dmg"
  name "Kkachi"
  desc "Tucks away idle browser tabs you keep meaning to close"
  homepage "https://github.com/pepsizerosugar/Kkachi"

  livecheck do
    url "https://github.com/pepsizerosugar/Kkachi"
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Kkachi.app"

  zap trash: [
    "~/Library/Application Support/Kkachi",
    "~/Library/Preferences/io.github.pepsizerosugar.Kkachi.plist",
  ]
end
