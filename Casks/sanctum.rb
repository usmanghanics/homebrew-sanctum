cask "sanctum" do
  version "0.5.0"
  sha256 "282434e61cf374ce704920108e3817817faadfa3060459874b42fa02c5abe35f"

  url "https://github.com/usmanghanics/sanctum-releases/releases/download/v#{version}/Sanctum-#{version}.pkg"
  name "Sanctum"
  desc "Checks what AI agents do on your computer before it happens"
  homepage "https://getsanctum.vercel.app/"

  livecheck do
    url "https://raw.githubusercontent.com/usmanghanics/sanctum-releases/main/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  pkg "Sanctum-#{version}.pkg"

  # Sanctum's own uninstall runs first, as you: it takes its hook out of Claude Code and Codex, puts
  # back MCP servers it wrapped, stops its services, and moves ~/.sanctum to the Trash.
  uninstall early_script: {
              executable:   "/Applications/Sanctum.app/Contents/Resources/bin/sanctum",
              args:         ["uninstall", "--all"],
              must_succeed: false,
            },
            quit:         "com.bluex.sanctum",
            pkgutil:      "com.bluex.sanctum.pkg",
            delete:       [
              "/Applications/Sanctum.app",
              "/Library/Application Support/Sanctum",
            ]

  zap trash: [
    "~/.sanctum",
    "~/Library/Caches/com.bluex.sanctum",
    "~/Library/WebKit/com.bluex.sanctum",
  ]
end
