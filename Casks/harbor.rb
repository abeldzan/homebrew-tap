cask "harbor" do
  version "0.1.5"
  sha256 "8f32bf695e1e7edac0d450b8da40fb3513d4b1416a05fbc597501f8742eb675c"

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
