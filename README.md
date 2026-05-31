# Hayabus Hack Tool

> A PowerShell-based security utility that runs [Hayabusa](https://github.com/Yamato-Security/hayabusa) on Windows endpoints and pipes detection alerts directly into Windows Event Logs for centralized collection.

---

## 🔍 What Does It Do?

Hayabus Hack Tool automates threat detection on Windows machines by:

1. Running **Hayabusa** — a fast, Sigma-compatible log analyzer — on a scheduled basis  
2. Parsing the detection results from the CSV output  
3. Writing each alert as a structured **Windows Event Log** entry under the `Application` channel  

This makes it easy to forward alerts through **Windows Event Collection (WEC)** or ingest them into any SIEM that supports Windows Event Forwarding.

---

## ⚡ Why Use This?

| Benefit | Details |
|---|---|
| **Distributed Processing** | Offload rule evaluation to endpoints instead of doing it all centrally in the SIEM |
| **Native Integration** | Uses the built-in Windows Event Log infrastructure — no extra agents or pipelines needed |
| **Sigma Rule Support** | Leverages the massive open-source [SigmaHQ](https://github.com/SigmaHQ/sigma) ruleset via Hayabusa |
| **Lightweight** | Runs as a scheduled task with minimal overhead |

---

## ⚠️ Things to Keep in Mind

- Detection runs on a **scheduled interval** (default: every 15 minutes), so it's not real-time
- Fast-moving attacks between scan windows could be missed
- Tune the schedule interval based on your security requirements vs. performance tradeoffs

---

## 🚀 Getting Started

### Prerequisites

- Windows OS with PowerShell 5.1+
- Administrator privileges

### Install

Run the [Install.ps1](./Install.ps1) script with admin privileges. It will:

- Create an installation directory at `C:\Program Files\HayabusHackTool`
- Download the latest Hayabusa release from GitHub
- Register a scheduled task to run every 15 minutes
- Lock down folder permissions to Administrators only

```powershell
.\Install.ps1
```

### Uninstall

Run [Uninstall.ps1](./Uninstall.ps1) to remove the scheduled task and delete the installation folder.

```powershell
.\Uninstall.ps1
```

---

## ⚙️ Configuration

### Scan Interval

The default scan interval is **15 minutes**. To change it:

1. Modify the repetition interval of the scheduled task in `Install.ps1`
2. Update the `--time-offset` parameter passed to Hayabusa in the main script to match

### Rule Severity Level

By default only rules at **medium** level and above are processed. You can change the `$logLevel` variable in the main script to any of these values:

`informational` · `low` · `medium` · `high` · `critical` · `emergency`

You can also deploy custom Hayabusa rules by placing them in the installation directory.

---

## 📋 Event Log Format

All events are written under the **Application** channel with the source name **Hayabusa**.

Each severity level maps to a unique Event ID:

| Event ID | Severity |
|----------|----------|
| 1001 | Emergency |
| 1002 | Critical |
| 1003 | High |
| 1004 | Medium |
| 1005 | Low |
| 1006 | Informational |
| 9999 | Unknown |

The event body contains the full Hayabusa alert data including the original timestamp of the triggering event.

---

## 📸 Screenshots

![Splunk Dashboard View](./img/splunk-demo.png)

![Sample Event Log Output](./img/sample-output.png)

---

## 📄 License

MIT License — see [LICENSE](./LICENSE) for details.

---

**Author:** [vipulraj01](https://github.com/vipulraj01)
