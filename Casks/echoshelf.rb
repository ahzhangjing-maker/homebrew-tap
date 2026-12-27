cask "echoshelf" do
  version "2.4.0"
  sha256 "4673084793947f77b05272df721134c1cf73bd5960558faf02890319cb0440d6"

  url "https://github.com/ahzhangjing-maker/echoshelf/releases/download/v#{version}/EchoShelf_#{version}_universal.dmg"
  name "EchoShelf"
  desc "Open-source local-first AI Audiobook Workspace"
  homepage "https://ahzhangjing-maker.github.io/echoshelf/home/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "EchoShelf.app"

  zap trash: [
    "~/Library/Application Support/io.github.ahzhangjing.echoshelf",
    "~/Library/Caches/io.github.ahzhangjing.echoshelf",
    "~/Library/Preferences/io.github.ahzhangjing.echoshelf.plist",
    "~/Library/Saved Application State/io.github.ahzhangjing.echoshelf.savedState",
    "~/Library/WebKit/io.github.ahzhangjing.echoshelf",
  ]
end
