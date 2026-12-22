cask "harbor" do
  version "0.1.1"
  sha256 "23be974e28de4d622477c7a5741037c1d5b460d0e268741b43ce6e2ec42e8cda"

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
