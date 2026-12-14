cask "nib" do
  version "1.0.1"
  sha256 "86e2184c150db0d16139aef80dd028e136e6e632e12fe94926f98ebf89c37ea7"

  url "https://github.com/alshimo/Nib/releases/download/v#{version}/Nib.zip"
  name "Nib"
  desc "Rewrite, translate and dictate text in any app with AI"
  homepage "https://github.com/alshimo/Nib"

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Nib.app"

  # Nib isn't notarized; it's ad hoc signed. Clearing the download quarantine
  # lets it open without Gatekeeper's "can't be opened" dialog.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Nib.app"]
  end

  uninstall quit: "com.alshimo.nib"

  zap trash: "~/Library/Preferences/com.alshimo.nib.plist"

  caveats <<~EOS
    Open Nib from Applications, then allow Accessibility (and Microphone for
    voice commands) when asked, and add an OpenAI or OpenRouter key in Settings.
  EOS
end
