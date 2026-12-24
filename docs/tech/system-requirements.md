# TAYGAN — Preliminary Target System Requirements

> All requirements below are **Targets for testing**, not guaranteed minimum specifications. Final requirements must be set only after profiling and load testing.

## Developer baseline

- Device: Acer Aspire A325-45.
- CPU: Intel Celeron N4500.
- RAM: 8 GB.
- GPU: integrated Intel UHD Graphics.
- OS: Windows 11.
- Initial graphics baseline: Godot 4 Compatibility Renderer.
- Testing target: 720p / 30 FPS. This is not a guarantee.

## PC targets — preliminary

### Minimum target profile
- Windows 10/11 64-bit or Linux 64-bit.
- 8 GB RAM.
- Integrated or entry-level discrete GPU capable of the selected Compatibility profile.
- 720p / 30 FPS target.

### Recommended target profile
- 16 GB RAM.
- Mid-range CPU/GPU.
- 1080p / 60 FPS target with a suitable renderer and driver.

Exact GPU models and minimum OS versions remain to be tested; do not treat illustrative hardware examples as final certification requirements.

## Android targets — preliminary

### Minimum target profile
- Android 9+ is a research starting point, not a confirmed compatibility promise.
- 4 GB RAM class devices and OpenGL ES 3.0 compatibility are candidate test cases.
- 540p–720p / 30 FPS target for measurement.

### Recommended target profile
- Mid-range device with 8 GB RAM.
- A suitable Mobile rendering path and Vulkan support where available.
- 1080p / 60 FPS is an aspirational test target, not a guarantee.

Actual compatibility must be checked on real devices and export builds.

## iOS

**Research:** iOS support requires separate investigation of the selected Godot version, export templates, platform APIs and real Apple devices. Do not assume universal Metal support without an export/device test.
