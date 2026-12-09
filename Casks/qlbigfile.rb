cask "qlbigfile" do
  version "0.1.0"
  sha256 "5f4c0b3e48b5570c6237324a2874fe46419b06f9f3f7029c0bb7541349c045ff"

  url "https://github.com/TypoStudio/qlbigfile/releases/download/v#{version}/QLBigFile-#{version}.dmg"
  name "QLBigFile"
  desc "Quick Look extension that previews huge logs, TSV and gz files lazily"
  homepage "https://github.com/TypoStudio/qlbigfile"

  auto_updates false
  depends_on macos: :sonoma

  app "QLBigFile.app"

  zap trash: [
    "~/Library/Containers/kr.typostudio.QLBigFile",
    "~/Library/Containers/kr.typostudio.QLBigFile.Preview",
  ]

  caveats <<~EOS
    Launch QLBigFile once so macOS registers the Quick Look extension. After
    that you can quit it — previews keep working.
      open -a QLBigFile

    Then select a .log, .tsv or .gz file in Finder and press the space bar.

    QLBigFile is ad-hoc signed (not notarized). If macOS blocks it on first
    launch:
      xattr -dr com.apple.quarantine "/Applications/QLBigFile.app"
  EOS
end
