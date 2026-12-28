cask "harbor" do
  version "0.1.4"
  sha256 "ed2150a99ff990e175562a43bd131634101d5911b46b4731b360b0f26fbaa9a3"

  url "https://github.com/abeldzan/harbor/releases/download/v#{version}/Harbor.dmg"
  name "Harbor"
  desc "Docker, Kubernetes, Linux and Windows in one app"
  homepage "https://harbor.abeldzan.dev/"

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
