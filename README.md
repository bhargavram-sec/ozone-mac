# Ozone for macOS

**Turn the outer edges and corners of your MacBook or Magic Trackpad into tactile hardware sliders.**  
Built in pure native **Swift + AppKit** — **12 MB RAM**, **0% idle CPU**, **1 single process**, and **zero WebView bloat**.

🌐 **Website & Download:** [https://bhargavram-sec.github.io/ozone-mac/](https://bhargavram-sec.github.io/ozone-mac/)  
📦 **Direct Download (`.dmg`, Universal Apple Silicon + Intel):** [**Download Ozone-1.0.0.dmg**](https://github.com/bhargavram-sec/ozone-mac/releases/latest/download/Ozone-1.0.0.dmg)

---

## Quick Install (Recommended — Skips Gatekeeper Prompt Automatically)

### Option A: 1-Line Terminal Installer (Fastest)
```bash
curl -fsSL https://bhargavram-sec.github.io/ozone-mac/install.sh | bash
```

### Option B: Homebrew
```bash
brew tap bhargavram-sec/ozone https://github.com/bhargavram-sec/ozone-mac && brew install --cask --no-quarantine ozone
```

### Option C: Manual `.dmg` Installer
1. Download [**`Ozone-1.0.0.dmg`**](https://github.com/bhargavram-sec/ozone-mac/releases/latest/download/Ozone-1.0.0.dmg).
2. Open `Ozone-1.0.0.dmg` and drag **`Ozone.app`** into **`Applications`**.
3. If macOS shows an unverified developer prompt on first launch, run:
   ```bash
   xattr -cr /Applications/Ozone.app
   ```
   *(or click **Open Anyway** in **System Settings → Privacy & Security**).*

---

## Default Trackpad Gestures

| Trackpad Zone | Gesture | Action |
| :--- | :--- | :--- |
| **Right Outer Edge** | 1-finger slide up / down | System Volume + Force Touch haptics |
| **Left Outer Edge** | 1-finger slide up / down | Screen Brightness + Force Touch haptics |
| **Top Outer Edge** | 1-finger slide left / right | Keyboard Backlight |
| **Bottom Outer Edge** | 2-finger flick left / right | Previous / Next Track |
| **Bottom Outer Edge** | 1-finger slow slide left / right | Smooth Media Timeline Scrubbing |
| **Bottom Outer Edge** | 1-finger double-tap | Play / Pause |
| **4 Outer Corners** | 1-finger double-tap | Lock Screen · Mute · Mission Control · Screenshot *(customizable)* |

---

## First-Launch Setup (10 Seconds)

1. Open **Ozone** from `/Applications` — a concentric ring icon (`◎`) appears in your top-right menu bar.
2. When prompted, enable **Ozone** in **System Settings → Privacy & Security → Accessibility** so your mouse cursor freezes completely still (`0 px` drift) while sliding along an outer edge.
3. Click **`◎` → Settings…** anytime to view the **Live Trackpad Zone Preview**, adjust edge rim thickness (`2%–14%`), tune sensitivity, or customize corner actions.

---

## Performance & Footprint

| Metric | Typical WebView Utility | **Ozone (Pure Swift + AppKit)** |
| :--- | ---: | ---: |
| **Physical RAM (Idle)** | ~127 MB | **~12 MB (10× lighter)** |
| **Background Processes** | 7 processes | **1 native process** |
| **Idle CPU** | 0.0% – 0.3% | **0.0% (100% event-driven)** |
| **Architecture** | Universal | **Universal (`arm64` + `x86_64`), macOS 14+** |
