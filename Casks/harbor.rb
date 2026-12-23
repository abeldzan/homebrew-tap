cask "harbor" do
  version "0.1.3"
  sha256 "e45d9012d4cce09337acaa3aa28dcf9d25607dbba1d6e3888410d3946aa526cd"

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
