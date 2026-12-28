# Cryptographic Timestamp Proof — paper_cohomological-k-consistency-group-csps (v6)

This document certifies the exact cryptographic SHA-256 fingerprint(s) of the artifact(s) listed below
at the stated UTC time(s), using zero-trust, independently verifiable third-party timestamping protocols.
Only 32-byte SHA-256 hashes left the author's workstation to obtain these proofs.

## Timestamp Status at a Glance
- **Certified Artifact / Version:** `paper_cohomological-k-consistency-group-csps (v6)`
- **Proof Package Generated:** `2026-12-28 02:10:31 UTC`
- **Manifest (`SHA256SUMS.txt`) SHA-256:** `3f075c7bb485b2d76f2331b6776e52200f9ae624fe9e05e1f3a6859dee8e0f09`
- **RFC 3161 Trusted Timestamp (Instant UTC):** **VERIFIED — 2026-12-28 02:10:25 UTC** (signed by DigiCert, serial `0x42AA82AFC027CC87F4414B18C87353B3`; verified locally with OpenSSL against system CA root bundle)
- **OpenTimestamps (Bitcoin Blockchain):** **Pending Bitcoin confirmation — submitted 2026-12-28 02:10 UTC** (4 public Bitcoin calendar(s) committed; Bitcoin block inclusion typically completes in 1–2 hours; not yet Bitcoin-confirmed)

## Certified Files & Exact SHA-256 Fingerprints
| File | Size (bytes) | SHA-256 |
|---|---:|---|
| `coset_csp_solvable_focused_v6.pdf` | 790,424 | `4496e354b7557993c1c4fd73883a1e4bd6fa128c48ec2f71fe849d821b68c9ef` |
| `coset_csp_solvable_focused_v6.tex` | 7,123 | `6b563a8e2592350feee6802138cfa8d899e2c0de219ce79ea27a57c6058dfacb` |
| `coset_csp_solvable_focused_v6_source.zip` | 44,425 | `061ec514a6bcb39dbda0900a11cc9b6f8f59a34bfc2ef10d75dac9f3e78142cd` |

## Cryptographic Proof Files in This Folder
- **RFC 3161 (`.tsr`):** `SHA256SUMS.txt.tsr` certifies `SHA256SUMS.txt` (SHA-256 `3f075c7bb485b2d76f2331b6776e52200f9ae624fe9e05e1f3a6859dee8e0f09`) at **`2026-12-28 02:10:25 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **RFC 3161 (`.tsr`):** `coset_csp_solvable_focused_v6.pdf.tsr` certifies `coset_csp_solvable_focused_v6.pdf` (SHA-256 `4496e354b7557993c1c4fd73883a1e4bd6fa128c48ec2f71fe849d821b68c9ef`) at **`2026-12-28 02:10:25 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **OpenTimestamps (`.ots`):** `SHA256SUMS.txt.ots` certifies `SHA256SUMS.txt` (SHA-256 `3f075c7bb485b2d76f2331b6776e52200f9ae624fe9e05e1f3a6859dee8e0f09`) — **Pending Bitcoin confirmation — submitted 2026-12-28 02:10 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).
- **OpenTimestamps (`.ots`):** `coset_csp_solvable_focused_v6.pdf.ots` certifies `coset_csp_solvable_focused_v6.pdf` (SHA-256 `4496e354b7557993c1c4fd73883a1e4bd6fa128c48ec2f71fe849d821b68c9ef`) — **Pending Bitcoin confirmation — submitted 2026-12-28 02:10 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).

## Public Links & Third-Party Web Archives
- **Zenodo:** https://doi.org/10.5281/zenodo.25702069
- **GitHub:** https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/tree/v6
- **Wayback Machine** (`https://doi.org/10.5281/zenodo.25702069`): `unavailable` (Best-effort ping did not complete within 6s (TimeoutError: The read operation timed out))
- **Wayback Machine** (`https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/tree/v6`): `unavailable` (Best-effort ping did not complete within 6s (TimeoutError: The read operation timed out))
- **Software Heritage** (`https://github.com/david44hello/paper_cohomological-k-consistency-group-csps`): `accepted` -> https://archive.softwareheritage.org/browse/origin/directory/?origin_url=https%3A%2F%2Fgithub.com%2Fdavid44hello%2Fpaper_cohomological-k-consistency-group-csps (Save request status: accepted)

## How Anyone Can Independently Verify This Proof

1. **Check that the artifact files match the signed manifest:**
   ```bash
   sha256sum -c SHA256SUMS.txt
   ```
2. **Verify the OpenTimestamps Bitcoin proof (no installation required):**
   - Drag and drop `SHA256SUMS.txt` and `SHA256SUMS.txt.ots` onto **https://opentimestamps.org**
   - Or drag and drop `coset_csp_solvable_focused_v6.pdf` and `coset_csp_solvable_focused_v6.pdf.ots` directly onto **https://opentimestamps.org**
   - Or from the command line (`opentimestamps-client`):
     ```bash
     ots verify SHA256SUMS.txt.ots
     ```
3. **Verify the instant RFC 3161 UTC timestamp with standard OpenSSL:**
   ```bash
   openssl ts -verify -in SHA256SUMS.txt.tsr -data SHA256SUMS.txt -CAfile /etc/ssl/certs/ca-certificates.crt
   openssl ts -reply -in SHA256SUMS.txt.tsr -text
   ```
