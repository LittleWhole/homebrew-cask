cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.127-0"
  sha256 arm:          "0fd370bc746b267ed4828d90ae6e69ce640fee74fb2f779c67550c4745963a39",
         intel:        "87d8716ef02a31f4b35a4d8f4af0c6b182122fc0824ccb020af9e1f1de3ac989",
         arm64_linux:  "461095ca50822b78931d6b7ca532d561da1abbe5266be10f2b15e42afc67678b",
         x86_64_linux: "4ccb2a59062fc3c4a0ad9e127b7231ebca8ff0d4a515b738e53c57ca27de7337"

  on_macos do
    depends_on macos: :ventura
  end

  url "https://github.com/github/copilot-cli/releases/download/v#{version}/copilot-#{os}-#{arch}.tar.gz"
  name "GitHub Copilot CLI"
  desc "Brings the power of Copilot coding agent directly to your terminal"
  homepage "https://docs.github.com/en/copilot/concepts/agents/about-copilot-cli"

  livecheck do
    url :url
    regex(/^v?(\d+(?:[.-]\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  auto_updates true
  conflicts_with cask: "copilot-cli"

  binary "copilot"
  generate_completions_from_executable "copilot", "completion"

  zap trash: [
    "~/.copilot",
    "~/Library/Caches/copilot",
  ]
end
