# Digital Forensics and Steganography: Recovering Hidden Data from a JPG Image

Course-end cybersecurity project by **Haritha S Nair** (`harithasarachandran@gmail.com`), demonstrating how hidden text is embedded into a JPG image using **SilentEye**, permanently deleted from a 2-disk VirtualBox lab setup, acquired with **AccessData FTK Imager**, recovered with **Autopsy**, and decoded back to plaintext.

## Lab Environment & Case Details

| Component | Configuration |
|---|---|
| Host OS / Hypervisor | Oracle VM VirtualBox — `01 - Windows Server 2022` |
| Disk 0 (OS) | `40.00 GB` (`C:` 30 GB, `E:` 10 GB) |
| Disk 1 (`Data (F:)`) | `2.00 GB` VHD — MBR, NTFS (`F:\Pictures_Sample`, `F:\StegFiles`) |
| Disk 2 (`Evidence (G:)`) | `20.00 GB` VHD — MBR, NTFS (`G:\StegFilesRecovery`, `G:\AutopsyDirectory`, `G:\Recovered data`) |
| Steganography Tool | **SilentEye** (JPEG format, Luminance interval `k = 5`, Quality `75%`, Header position `bottom`, Charset `UTF8`) |
| Forensic Acquisition | **AccessData FTK Imager 4.7.1.2** (`Case02` / `Evi-02` / `StegContents.001` & `.002`, 1500 MB fragments) |
| Forensic Recovery | **Autopsy 4.22.1** (`case 01`, recovered `01.jpg` to `G:\Recovered data`) |

## Repository Structure

```text
digital-forensics-steganography-jpg/
├── README.md
├── LICENSE
├── .gitignore
├── docs/
│   ├── lab-walkthrough.md
│   └── forensic-report.md
├── case-notes/
│   └── chain-of-custody.json
└── scripts/
    └── verify-image-hashes.ps1
```

## Quick Start (Verify Acquired Disk Image Hashes)

```powershell
.\scripts\verify-image-hashes.ps1 -EvidenceDir "G:\StegFilesRecovery"
```

## Workflow Summary

1. **Provision 2-Disk Lab** — Attach a 2 GB Data disk (`F:`) and a 20 GB Evidence disk (`G:`) in VirtualBox, initialize both as MBR/NTFS.
2. **Prepare & Encode** — Place sample JPG images in `F:\Pictures_Sample` and embed text into `01.jpg` using SilentEye (`F:\StegFiles\01.jpg`).
3. **Delete Evidence** — Permanently delete the encoded file (bypassing/emptying the Recycle Bin).
4. **Acquire Disk Image** — Image `\\.\PHYSICALDRIVE1` (`Data (F:)`) with FTK Imager 4.7.1.2 to `G:\StegFilesRecovery\StegContents` (raw `.001`/`.002`).
5. **Recover Deleted File** — Load `StegContents.001` in Autopsy 4.22.1, locate `01.jpg` under *Deleted Files*, and export it to `G:\Recovered data\01.jpg`.
6. **Decode Payload** — Open the recovered `01.jpg` in SilentEye using the same JPEG encoding parameters (`k = 5`, header `bottom`, `UTF8`) to reveal the hidden text.
