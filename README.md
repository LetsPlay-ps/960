<div align="center">

  <img src="logo.png" alt="Let's Play PS4 Host Logo" width="280" style="border-radius: 20px; filter: drop-shadow(0 0 30px rgba(0, 240, 255, 0.6));" />

  # 🎮 LET'S PLAY • PS4 EXPLOIT HOST
  ### ⚡ Premium WebKit & Kernel Exploit Suite for PS4 FW 7.00 - 9.60 ⚡

  <p align="center">
    <strong>Crafted & Maintained by <a href="#-developer--lead">Ahmed Elattar</a></strong>
  </p>

  <!-- Badges -->
  <p align="center">
    <img src="https://img.shields.io/badge/Developer-Ahmed%20Elattar-00f0ff?style=for-the-badge&logo=github&logoColor=black" alt="Developer">
    <img src="https://img.shields.io/badge/Platform-PlayStation%204-003791?style=for-the-badge&logo=playstation&logoColor=white" alt="PlayStation 4">
    <img src="https://img.shields.io/badge/Firmware-7.00%20--%209.60-7928ca?style=for-the-badge" alt="Firmware">
    <img src="https://img.shields.io/badge/Payload-GoldHEN%20Loaded-00ff88?style=for-the-badge&logo=dependabot&logoColor=black" alt="GoldHEN">
    <img src="https://img.shields.io/badge/Cache-100%25%20Offline-ff0080?style=for-the-badge" alt="Offline Ready">
    <img src="https://img.shields.io/badge/License-AGPL--3.0-f59e0b?style=for-the-badge" alt="License">
  </p>

  <p align="center">
    <a href="#-features">Features</a> •
    <a href="#-firmware-support-matrix">Compatibility</a> •
    <a href="#-how-to-run-locally">Quick Start</a> •
    <a href="#-how-to-use-on-ps4">PS4 Setup</a> •
    <a href="#-upload-to-github">GitHub Sync</a> •
    <a href="#-developer--lead">Developer</a>
  </p>

</div>

---

> [!IMPORTANT]
> **Let's Play Host** is a state-of-the-art, research-oriented exploit environment designed for PlayStation 4 consoles running system firmware **7.00 through 9.60**. Built with modern WebKit UAF SSV and the robust **Lapse Kernel Exploit v2.04**, it guarantees maximum reliability, full AIO kernel patches, and instantaneous **GoldHEN** payload injection in one single click.

---

## 🌟 Exploit Pipeline Architecture

The host executes in a deterministic, sequential pipeline optimized for WebKit stability:

```
┌─────────────────────────┐
│   PS4 Web Browser       │ ➔ User visits Let's Play Host (Local LAN IP)
└────────────┬────────────┘
             │
             ▼
┌─────────────────────────┐
│   AppCache Verification │ ➔ Automatically caches assets for 100% offline usage
└────────────┬────────────┘
             │
             ▼
┌─────────────────────────┐
│   PSFree WebKit Exploit │ ➔ UAF SSV ➔ Relative Read ➔ Full Userland Arbitrary R/W
└────────────┬────────────┘
             │
             ▼
┌─────────────────────────┐
│   Lapse Kernel Exploit  │ ➔ Double-free AIO entry ➔ Leak addresses ➔ Kernel ARW
└────────────┬────────────┘
             │
             ▼
┌─────────────────────────┐
│   Kernel Patches & HEN  │ ➔ AIO fixes applied ➔ payload.bin (GoldHEN) executed!
└─────────────────────────┘
```

---

## ✨ Key Features & Highlights

| Feature | Description |
| :--- | :--- |
| 🎨 **Cyberpunk Gaming UI** | High-end dark theme with vibrant neon glow, responsive layout, and interactive micro-animations. |
| ⚡ **PSFree & Lapse Engine v2.04** | Sequential C-like execution flow eliminating timing race conditions and maximizing success rates. |
| 🛡️ **Kernel AIO Stability Patches** | Merged Al-Azif and ABC stability fixes that prevent kernel panics and random reboots. |
| 📶 **100% Offline Capability** | Powered by HTML5 Application Cache manifest (`psfree_lapse.cache`) for internet-free execution. |
| 🖥️ **Live Styled Terminal** | Real-time color-coded exploit logger with stages output, error tracking, and copy-to-clipboard tools. |
| 🚀 **Instant Local Server** | Custom multi-threaded Python server with automated LAN IP discovery for instant PS4 access. |
| 📦 **One-Click GitHub Uploader** | Built-in deployment wizard (`UPLOAD_TO_GITHUB.bat`) for effortless version control and backup. |

---

## 🎮 Supported Firmware Matrix

The exploit engine dynamically checks and adapts its memory layout and SSV offsets to the detected firmware:

| Firmware Version | Platform | WebKit Exploit | Kernel Exploit | GoldHEN Support | Status |
| :---: | :---: | :---: | :---: | :---: | :---: |
| **7.00 - 7.02** | PS4 | PSFree UAF | Lapse v2.04 | Auto-Injected | ✅ Full Support |
| **7.50 - 7.55** | PS4 | PSFree UAF | Lapse v2.04 | Auto-Injected | ✅ Full Support |
| **8.00 - 8.03** | PS4 | PSFree UAF | Lapse v2.04 | Auto-Injected | ✅ Full Support |
| **8.50 - 8.52** | PS4 | PSFree UAF | Lapse v2.04 | Auto-Injected | ✅ Full Support |
| **9.00**        | PS4 | PSFree UAF | Lapse v2.04 | Auto-Injected | 🏆 Recommended |
| **9.03 - 9.04** | PS4 | PSFree UAF | Lapse v2.04 | Auto-Injected | ✅ Full Support |
| **9.50 - 9.60** | PS4 | PSFree UAF | Lapse v2.04 | Auto-Injected | ✅ Full Support |

---

## 🚀 How to Run Locally (طريقة التشغيل على جهاز الكمبيوتر)

You can launch the host server locally with zero configuration:

### Option 1: One-Click Launcher (الأسرع والأسهل)
1. Double-click the **`RUN_SERVER.bat`** file in this folder.
2. The server will launch, scan your network adapters, and automatically display your local LAN IP:
   ```text
   =================================================================
      🎮  LET'S PLAY - PS4 EXPLOIT HOST SERVER  🎮
   =================================================================
    [✔] Server Status: RUNNING ACTIVE
    👉 Open one of the following URLs in your PS4 Web Browser:
    ⭐ http://192.168.X.X:8080/
   ```
3. Your default desktop browser will automatically open to preview the host.

### Option 2: Python Command Line
Run the dedicated server script directly:
```bash
python server.py
```

> [!TIP]
> `server.py` automatically sets the proper HTTP MIME types required by the PS4 browser:
> - `.cache` ➔ `text/cache-manifest`
> - `.bin` ➔ `application/octet-stream`
> - `.js` ➔ `application/javascript`

---

## 🕹️ How to Use on PS4 (طريقة الاستخدام على جهاز البلايستيشن)

Follow these simple steps on your PlayStation 4 console:

1. **Network Setup**: Ensure your PS4 and computer are connected to the **same local Wi-Fi or LAN network**.
2. **Open Browser**: Launch the **Internet Browser** on your PS4.
3. **Navigate to Host**: Type the IP and port displayed by `RUN_SERVER.bat` (for example: `http://192.168.1.50:8080/`).
4. **Offline Caching**: If visiting for the first time, the host will redirect to `cache.html` to download the offline files. Once completed (100%), it will return to `index.html`.
5. **Trigger Exploit**: Click **`🎮 Start Jailbreak`**.
6. **Watch the Console**: The terminal will display progress through WebKit and Lapse stages. Once finished, you will see `Kernel exploit succeeded` and `GoldHen loaded`.

> [!NOTE]
> Once cached, you can disconnect your PS4 from the internet completely and load the host from the browser history or bookmarks anytime!

---

## 📤 Upload & Sync to GitHub (طريقة الرفع والمزامنة مع جيت هب)

We created a custom automated upload wizard for your GitHub repository:

### Method A: Configure and Run
1. Open **`UPLOAD_TO_GITHUB.bat`** in Notepad.
2. Set your repository URL at the top:
   ```bat
   set "REPO_URL=https://github.com/YOUR_USERNAME/YOUR_REPOSITORY.git"
   ```
3. Save and double-click **`UPLOAD_TO_GITHUB.bat`**.

### Method B: Interactive Prompt
Simply double-click **`UPLOAD_TO_GITHUB.bat`** (or run `upload_to_github.ps1` in PowerShell). The wizard will prompt you to paste your GitHub repository link and will automatically perform:
- `git init`
- `git add .`
- `git commit -m "Upload Let's Play Host"`
- `git branch -M main`
- `git remote add origin <URL>`
- `git push -u origin main`

---

## 📁 Repository Structure & Assets

```text
├── 📄 index.html             # Main Let's Play Host web interface
├── 📄 cache.html             # Offline AppCache installer with animated progress bar
├── 📜 bundle.js              # Complete PSFree & Lapse exploit engine (Single-file JS)
├── 📦 payload.bin            # GoldHEN payload binary (auto-injected into kernel)
├── ⚙️ psfree_lapse.cache     # AppCache manifest configuration for offline hosting
├── 🖼️ logo_transparent.png   # Ultra-clean transparent neon gaming emblem
├── 🖼️ logo.png               # High-resolution Let's Play branding artwork
├── 🖼️ icon0.png              # Standard 512x512 square PS4 homebrew icon
├── 🐍 server.py              # Custom Python HTTP server with LAN IP auto-discovery
├── ⚡ RUN_SERVER.bat         # One-click double-clickable server runner
├── 📤 UPLOAD_TO_GITHUB.bat   # Automated Git initialization and GitHub uploader
├── 💻 upload_to_github.ps1   # PowerShell automated GitHub deployment script
└── 📖 README.md              # Project documentation and architectural guide
```

---

## 👨‍💻 Developer & Lead

<div align="center">

  ### 👑 **Ahmed Elattar**
  *Lead Developer, System Architect & UI Designer*

  [![GitHub](https://img.shields.io/badge/GitHub-Profile-181717?style=for-the-badge&logo=github)](https://github.com/)
  [![Status](https://img.shields.io/badge/Role-Project%20Maintainer-00f0ff?style=for-the-badge)](#)

  *"Dedicated to pushing the boundaries of PS4 homebrew accessibility, aesthetics, and stability."*

</div>

---

## 👏 Acknowledgments & Special Thanks

- **Ahmed Elattar** for project transformation, UI modernization, scripts automation, and branding.
- **ABC** for the foundational PSFree and Lapse core exploit architecture.
- **kmeps4** and **Al-Azif** for their trailblazing research and original PSFree repositories.
- **Feyzee** and the **ps4dev team** for continuous technical contributions and ecosystem testing.

---

## ⚖️ Legal Disclaimer

> [!CAUTION]
> This repository and its contents are strictly intended for **educational, academic research, and personal homebrew testing purposes only**. 
> The authors and contributors assume **no liability or responsibility** for any potential damage, system instability, or policy violations that may arise from using this software. Always test responsibly on hardware you own.

<div align="center">
  <sub>Let's Play Host • Crafted with precision by Ahmed Elattar • © 2026</sub>
</div>
