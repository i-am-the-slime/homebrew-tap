cask "lektor" do
  version "0.2.0"
  sha256 "2a134974a185999e0357fc5bce75da76c20c7d5a1df5f6f6e686632d5b42daab"

  url "https://github.com/i-am-the-slime/homebrew-tap/releases/download/lektor-#{version}/Lektor-macos-arm64.zip"
  name "Lektor"
  desc "Turns bullet drafts into prose, with an agent beside the text"
  homepage "https://github.com/i-am-the-slime/homebrew-tap"

  depends_on arch: :arm64
  depends_on :macos

  app "Lektor/Lektor.app"

  # Fonts that are there already stay as they are, so this isn't a `font` stanza.
  postflight do
    fonts = Pathname("~/Library/Fonts").expand_path
    fonts.mkpath
    staged_path.glob("Lektor/Fonts/*").each do |font|
      FileUtils.cp font, fonts unless (fonts/font.basename).exist?
    end
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Lektor.app"]
  end

  caveats <<~EOS
    The agent needs Bun (https://bun.sh) or Node 22+, and a Claude sign-in (claude /login).
  EOS
end
