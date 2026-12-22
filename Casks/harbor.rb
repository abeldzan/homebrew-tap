cask "harbor" do
  version "0.1.0"
  sha256 "59ff58c53869c673b673713f85b4a105b8047da0e941d7a123d510c2d70251c3"

  url "https://github.com/abeldzan/harbor/releases/download/v#{version}/Harbor.dmg"
  name "Harbor"
  desc "Docker, Kubernetes, Linux and Windows in one app"
  homepage "https://abeldzan.github.io/harbor/"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Harbor.app"

  # Not notarized (no Apple Developer ID): clear the quarantine flag so Gatekeeper opens the ad-hoc signed app.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Harbor.app"],
        writable_paths: ["Harbor.app"],
        writable_base:  :appdir
  end
end
