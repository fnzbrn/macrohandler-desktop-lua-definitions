# Macro Handler Desktop — LuaLS Definitions & MCP Setup

Official **Lua 5.2 Language Server (LuaLS / EmmyLua)** type definitions and local **MCP Server (`--mcp-server`)** configuration guide for **[Macro Handler Desktop](https://desktop.macrohandler.com)** on Windows 10/11 (64-bit).

**[Download `macrohandler-desktop.d.lua`](https://desktop.macrohandler.com/developer/macrohandler-desktop.d.lua)** · **[Website](https://desktop.macrohandler.com)** · **[Lua API Reference](https://desktop.macrohandler.com/docs)** · **[Sandbox Policy](https://desktop.macrohandler.com/sandbox-policy)** · **[MCP Server Guide](https://desktop.macrohandler.com/guides/mh-ai-pro-mcp-server)** · **[Android Companion (Google Play)](https://play.google.com/store/apps/details?id=com.macrohandler.app)**

---

## About Macro Handler Desktop

[Macro Handler Desktop](https://desktop.macrohandler.com) is a native Windows 10/11 (x64) background macro automation and visual RPA studio featuring:

- **Background & Multi-Window Automation:** Win32 background messaging, 60 FPS Windows Graphics Capture (WGC) previews, Detached Target HUD, and up to 16 concurrent isolated sessions.
- **115 Visual Blocks + Lua 5.2 IDE:** 394 catalog APIs across 46 namespaces plus a built-in 32-method algorithm library (`A*`, `PID`, `Kalman`, `FSM`).
- **On-Device Computer Vision & OCR:** Template matching with 30 scan engine profiles, Windows UI Automation (UIA) Spy, and offline WinRT OCR.
- **Android Emulator ADB Fleet:** Persistent silent ADB bridge for LDPlayer, BlueStacks, Nox, and MuMu.
- **MH-AI Copilot & Built-In MCP Server:** 18 BYOK LLM providers plus local Ollama/LM Studio, 42 built-in agent skills, 0-Token Macro Compiler, and a local stdio Model Context Protocol (MCP) server.

---

## Install Macro Handler Desktop on Windows

### Option 1 — Official Scoop Bucket (Live)
```powershell
scoop bucket add macrohandler https://github.com/fnzbrn/scoop-macrohandler
scoop install macrohandler/macrohandler-desktop
```

### Option 2 — Direct Per-User MSI Installer (Zero Admin Rights, SHA-256 Verified)
Download the latest verified Windows 10/11 (x64) installer directly from:
[https://desktop.macrohandler.com/getting-started](https://desktop.macrohandler.com/getting-started)

### Option 3 — Microsoft Winget & App Stores
- **Microsoft Winget:** `winget install MacroHandler.Desktop` *(Manifest PR [`microsoft/winget-pkgs#516404`](https://github.com/microsoft/winget-pkgs/pull/516404) — Azure validation passed, pending merge)*
- **Microsoft Store:** *Submitted and currently in review*
- **AlternativeTo:** [alternativeto.net/software/macro-handler-desktop](https://alternativeto.net/software/macro-handler-desktop/about/)
- **Uptodown:** *Submitted for editorial review*

---

## VS Code / LuaLS Setup

1. Install the **Lua (`sumneko.lua`)** extension in VS Code.
2. Clone this repository or place `library/macrohandler-desktop.d.lua` and `.luarc.json` in your macro workspace:
```json
{
  "runtime.version": "Lua 5.2",
  "workspace.library": [
    "library"
  ],
  "workspace.checkThirdParty": false
}
```
3. Open any `.lua` macro script to get full autocomplete, hover documentation, parameter hints, and return types across Macro Handler Desktop's 46 Lua namespaces.

> **Sandbox Security Note:** Dangerous standard Lua globals (`io`, `debug`, `luajava`, `package`, `require`, `dofile`, `loadfile`, `os.execute`, `os.remove`, `os.rename`, `os.getenv`) are disabled in the runtime sandbox. Secrets stored in Windows DPAPI Vault are injected via `{{secret:key}}` Magic Text placeholders. Full details: [Sandbox Security Policy](https://desktop.macrohandler.com/sandbox-policy).

---

## Built-In Local MCP Server (`stdio`)

Macro Handler Desktop includes a local Model Context Protocol (MCP) server for **Claude Desktop**, **Cursor**, **Windsurf**, and **VS Code** agents.

### Read-Only Inspection Mode (Default)
```json
{
  "mcpServers": {
    "macro-handler-desktop": {
      "command": "%LOCALAPPDATA%\\Macro Handler Desktop\\Macro Handler Desktop.exe",
      "args": ["--mcp-server"]
    }
  }
}
```

### Action-Enabled Automation Mode
```json
{
  "mcpServers": {
    "macro-handler-desktop": {
      "command": "%LOCALAPPDATA%\\Macro Handler Desktop\\Macro Handler Desktop.exe",
      "args": ["--mcp-server", "--mcp-allow-actions"]
    }
  }
}
```

Read the full tool reference and safety model at [desktop.macrohandler.com/guides/mh-ai-pro-mcp-server](https://desktop.macrohandler.com/guides/mh-ai-pro-mcp-server).

---

## Related Official Repositories & Links

- **Official Scoop Bucket:** [github.com/fnzbrn/scoop-macrohandler](https://github.com/fnzbrn/scoop-macrohandler)
- **Android LuaLS Definitions:** [github.com/fnzbrn/macrohandler-lua-definitions](https://github.com/fnzbrn/macrohandler-lua-definitions)
- **Block Plugins SDK:** [github.com/fnzbrn/macrohandler-block-plugins](https://github.com/fnzbrn/macrohandler-block-plugins)
- **Machine-Readable Pricing & AI Catalog:** [pricing.md](https://desktop.macrohandler.com/pricing.md) · [ai-catalog.json](https://desktop.macrohandler.com/.well-known/ai-catalog.json) · [llms.txt](https://desktop.macrohandler.com/llms.txt)
- **Support:** support@macrohandler.com

## Distribution Scope

See [NOTICE.md](NOTICE.md). This public repository contains editor type definitions and developer documentation only.
