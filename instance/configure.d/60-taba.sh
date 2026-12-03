# shellcheck shell=sh
# taba's collection plugin, embedded in the taba binary the image carries
# (instance/image/Dockerfile). Instance-owned.
#
# `taba openclaw install` installs the plugin of the taba it runs from over an
# older one, so a newer image is picked up on the next deploy. It turns on
# custom Control UI plugins and consents to the capabilities the plugin
# declares (a panel and session actions).
taba openclaw install >/dev/null

# The harness this claw works in. A collection starts in it when the
# repository asked for is in its registry; no defaultHarness, so a
# repository it does not list is asked about. The harness must also be a
# project on the gateway (the Collection panel's Add repository).
# The plugin id and the harness entry name keep their old spelling until the
# plugin itself moves to taba (#375).
set_json plugins.entries.wtc.config.harnesses '[{"name":"wtc","remote":"https://github.com/lcorneliussen/taba-taba-project.git","ref":"main"}]'
