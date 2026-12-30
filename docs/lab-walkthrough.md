# Step-by-Step Lab Walkthrough

## Task 1: Virtual Disk Setup & Data Preparation
- In Oracle VM VirtualBox, attach two additional virtual hard disks to `01 - Windows Server 2022`:
  - `01 - Windows Server 2022_01.vhd` (`2.00 GB`) -> Initialize as **MBR**, format NTFS as `Data (F:)`.
  - `01 - Windows Server 2022_02.vhd` (`20.00 GB`) -> Initialize as **MBR**, format NTFS as `Evidence (G:)`.
- Copy sample JPG images into `F:\Pictures_Sample\` (`01.jpg` through `08.jpg`).

## Task 2: Steganography Embedding (SilentEye)
- Install **AccessData FTK Imager 4.7.1.2** and **SilentEye**.
- Open `F:\Pictures_Sample\01.jpg` in SilentEye and select **Encode**:
  - Format: `JPEG`
  - Luminance interval (`k`): `5`
  - JPEG quality: `75%`
  - Header position: `bottom`
  - Charset: `UTF8`
  - Destination: `F:\StegFiles\`

## Task 3: Permanent Deletion
- Permanently delete `F:\StegFiles\01.jpg` (bypassing or emptying the Recycle Bin).

## Task 4: Forensic Disk Acquisition (FTK Imager)
- Launch **AccessData FTK Imager 4.7.1.2** -> **File -> Create Disk Image**.
- Select **Physical Drive** -> `\\.\PHYSICALDRIVE1` (`VBOX HARDDISK ATA Device [2GB]`).
- Enter Evidence Item Information: Case `Case02`, Evidence `Evi-02`, Description `Stegnography Files Recovery`, Examiner `Examinar01`.
- Save image to `G:\StegFilesRecovery\StegContents` with `1500 MB` fragment size and compression `0`.

## Task 5: Deleted File Recovery (Autopsy 4.22.1)
- Create a new Single-User case `case 01` in `G:\AutopsyDirectory`.
- Add Data Source -> select `G:\StegFilesRecovery\StegContents.001`.
- Expand **File Views -> Deleted Files -> All**, locate `01.jpg`, and extract it to `G:\Recovered data\01.jpg`.

## Task 6: Hidden Message Extraction
- Open `G:\Recovered data\01.jpg` in **SilentEye**.
- Click **Decode** with matching settings (`JPEG`, `k = 5`, header position `bottom`, `UTF8`) to recover the embedded message.
