# Digital Forensics Investigation Summary

## Scope
Demonstrate end-to-end acquisition, recovery, and steganographic payload extraction from a simulated 2-disk Windows Server 2022 environment.

## Key Artifacts
- **Source Drive:** `\\.\PHYSICALDRIVE1` (`Data (F:)`, 2.00 GB NTFS)
- **Acquired Image:** `G:\StegFilesRecovery\StegContents.001` and `StegContents.002`
- **Recovered Evidence:** `G:\Recovered data\01.jpg` (`351 KB`)
- **Hidden Payload:** Successfully decoded from the recovered JPEG using SilentEye.

## Forensic Takeaways
- Standard permanent deletion (removing directory entries and emptying the Recycle Bin) leaves underlying file clusters intact until overwritten.
- Raw disk imaging (`FTK Imager`) preserves deleted artifacts and unallocated space for repeatable analysis (`Autopsy`).
- Even after deletion and recovery, embedded steganographic payloads remain intact inside recovered media files if clusters are uncorrupted.
