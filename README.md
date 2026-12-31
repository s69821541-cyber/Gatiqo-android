# GATIQO Android starter

A Flutter starter for GATIQO, designed for Android-first development.

## Build the APK with GitHub Actions
1. Upload the contents of this folder to the root of your GitHub repository.
2. Open the repository's **Actions** tab.
3. If prompted, enable GitHub Actions.
4. Open **Build GATIQO Android APK** and choose **Run workflow** (or push a commit).
5. When the run succeeds, open it and download the `gatiqo-release-apk` artifact.
6. Extract the ZIP on your phone and install `app-release.apk`. Android may ask you to allow installs from that source.

## Current prototype scope
- Premium blue/white home screen and bottom navigation.
- Search over illustrative sample trains.
- Sample coach composition and coach detail screens.
- Interactive 3-tier and 2-tier bay selection.
- 1A / chair-car classes and non-passenger vehicles have explanatory placeholders.

## Important limitations
This starter does **not** contain live railway data. Train compositions are sample data, and running status, PNR, seat availability and station boards are not connected. Do not rely on sample coach formations for travel. Before release, connect an authorised data provider and verify every coach layout and numbering scheme against current railway information.
