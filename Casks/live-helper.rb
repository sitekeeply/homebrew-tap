cask "live-helper" do
  arch arm: "arm64", intel: "x64"

  version "0.0.1"
  sha256 arm:   "e9b0f9c40ecd9b2b076d9199f437e21aaf667c00cf2b8f1f7c9fd45a7d06e463",
         intel: "6fab20c36babdbc6c7842fa42bd261b86bbdd4c01742db2059fbfd83305cb91c"

  url "https://github.com/sitekeeply/live-helper/releases/download/#{version}/live-helper-#{version}-macos-#{arch}.tar.gz"
  name "Live Helper"
  desc "Local voice workbench for Chinese speech synthesis"
  homepage "https://github.com/sitekeeply/live-helper"

  installer script: {
    executable: "live-helper-#{version}-macos-#{arch}/Install.command",
    sudo:       false,
  }

  uninstall launchctl: "io.sitekeeply.tts-workbench",
            delete:    [
              "~/Library/LaunchAgents/io.sitekeeply.tts-workbench.plist",
              "~/Library/Application Support/TTS Workbench/bin",
            ]

  caveats "Open http://127.0.0.1:7860 to use Live Helper."
end
