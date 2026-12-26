<p align="center"><img src="icon.png" width="128" alt="Glyde icon"></p>

<h1 align="center">Glyde</h1>

<p align="center">Hold a key and your MacBook trackpad becomes a control pad.<br>Free, for everyone.</p>

<p align="center"><a href="https://aanuj-guptaa.github.io/glyde/">Website</a> · <a href="https://github.com/aanuj-guptaa/glyde/releases/latest/download/Glyde.dmg">Download the .dmg</a></p>

## Install

Paste this in Terminal:

```
curl -fsSL https://aanuj-guptaa.github.io/glyde/i | sh
```

It downloads the latest version into Applications and opens it ([see the script](i)). Run it again any time to update.

---

While you hold **Right ⌘** (or any key you pick), your trackpad is split into parts:

- **Edges** are sliders: volume, brightness, keyboard light, or scroll, zoom, switch tabs and undo by sliding.
- **The top** is a row of up to 8 buttons: music controls, Mission Control, screenshots, copy and paste, any keyboard shortcut, open an app or a website, run a Shortcut.
- **The middle** is a normal click, or a place to draw shapes (a circle, a tick, a Z, swipes) that run actions.

Let go of the key and it's a normal trackpad again. Two or more fingers always keep doing what they usually do.

Every app can have its own layout, and there are 23 ready-made layouts for apps like Safari, Chrome, Zoom, Slack, VS Code and Figma. Layouts can be shared as `.glyde` files.

## Requirements

- A Mac with Apple silicon (M1 or newer). Intel Macs are planned for a future version.
- macOS 14 Sonoma or later.

## Using the .dmg instead

Glyde isn't signed with a paid Apple developer account yet, so when it's downloaded in a browser your Mac asks you to confirm it once:

1. Open `Glyde.dmg` and drag Glyde onto Applications. Open it from Applications.
2. If your Mac says it can't check Glyde, click **Done**, then go to **System Settings → Privacy & Security**, scroll down and click **Open Anyway** next to Glyde.

Either way, the welcome window then shows how to allow **Accessibility**, which Glyde needs to keep the pointer still and press keys for you. After an update, switch Glyde off and on again there. Your layouts stay.

## Privacy

Glyde has no account. Touches are read as they happen and never saved. The only thing it does online is ask GitHub whether there's a new version (a few times a day), which you can turn off in Settings → General.

## Updates

When a new version is out, Glyde shows a notification. Click it to see what's new, then **Update and Reopen**.

---

This repository holds Glyde's website and downloads. Found a problem? [Open an issue](https://github.com/aanuj-guptaa/glyde/issues).
