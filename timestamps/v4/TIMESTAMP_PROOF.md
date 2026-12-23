# Cryptographic Timestamp Proof — paper_cohomological-k-consistency-group-csps (v4)

This document certifies the exact cryptographic SHA-256 fingerprint(s) of the artifact(s) listed below
at the stated UTC time(s), using zero-trust, independently verifiable third-party timestamping protocols.
Only 32-byte SHA-256 hashes left the author's workstation to obtain these proofs.

## Timestamp Status at a Glance
- **Certified Artifact / Version:** `paper_cohomological-k-consistency-group-csps (v4)`
- **Proof Package Generated:** `2026-12-23 22:16:11 UTC`
- **Manifest (`SHA256SUMS.txt`) SHA-256:** `4a46518b5fee133ed6c2f5e76c430f0cb8d03c698fbc2dbfa1fc6c7d14d92a99`
- **RFC 3161 Trusted Timestamp (Instant UTC):** **VERIFIED — 2026-12-23 22:16:08 UTC** (signed by DigiCert, serial `0x5AF926D62D7359347359D6E9C1262ABF`; verified locally with OpenSSL against system CA root bundle)
- **OpenTimestamps (Bitcoin Blockchain):** **Pending Bitcoin confirmation — submitted 2026-12-23 22:16 UTC** (4 public Bitcoin calendar(s) committed; Bitcoin block inclusion typically completes in 1–2 hours; not yet Bitcoin-confirmed)

## Certified Files & Exact SHA-256 Fingerprints
| File | Size (bytes) | SHA-256 |
|---|---:|---|
| `coset_csp_solvable_focused_v4.pdf` | 813,115 | `b2298890bc5e21ac3abe9840c81ce5cc5e695382f950d41b7a5e72718d38c20b` |
| `coset_csp_solvable_focused_v4.tex` | 7,317 | `807e7832866506df16178423cdcc5872bf8c3038c4822d85a2b1010f619ff655` |
| `coset_csp_solvable_focused_v4_source.zip` | 44,274 | `aaf0727c88f9ec0700a50fc872f568d7d4b3fde905a78c3d324b75ef01e1787f` |

## Cryptographic Proof Files in This Folder
- **RFC 3161 (`.tsr`):** `SHA256SUMS.txt.tsr` certifies `SHA256SUMS.txt` (SHA-256 `4a46518b5fee133ed6c2f5e76c430f0cb8d03c698fbc2dbfa1fc6c7d14d92a99`) at **`2026-12-23 22:16:08 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **RFC 3161 (`.tsr`):** `coset_csp_solvable_focused_v4.pdf.tsr` certifies `coset_csp_solvable_focused_v4.pdf` (SHA-256 `b2298890bc5e21ac3abe9840c81ce5cc5e695382f950d41b7a5e72718d38c20b`) at **`2026-12-23 22:16:08 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **OpenTimestamps (`.ots`):** `SHA256SUMS.txt.ots` certifies `SHA256SUMS.txt` (SHA-256 `4a46518b5fee133ed6c2f5e76c430f0cb8d03c698fbc2dbfa1fc6c7d14d92a99`) — **Pending Bitcoin confirmation — submitted 2026-12-23 22:16 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).
- **OpenTimestamps (`.ots`):** `coset_csp_solvable_focused_v4.pdf.ots` certifies `coset_csp_solvable_focused_v4.pdf` (SHA-256 `b2298890bc5e21ac3abe9840c81ce5cc5e695382f950d41b7a5e72718d38c20b`) — **Pending Bitcoin confirmation — submitted 2026-12-23 22:16 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).

## Public Links & Third-Party Web Archives
- **Zenodo:** https://doi.org/10.5281/zenodo.25582444
- **GitHub:** https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/tree/v4
- **Wayback Machine** (`https://doi.org/10.5281/zenodo.25582444`): `http_520` (Best-effort ping returned HTTP 520 (non-fatal))
- **Wayback Machine** (`https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/tree/v4`): `http_520` (Best-effort ping returned HTTP 520 (non-fatal))
- **Software Heritage** (`https://github.com/david44hello/paper_cohomological-k-consistency-group-csps`): `accepted` -> https://archive.softwareheritage.org/browse/origin/directory/?origin_url=https%3A%2F%2Fgithub.com%2Fdavid44hello%2Fpaper_cohomological-k-consistency-group-csps (Save request status: accepted)

## How Anyone Can Independently Verify This Proof

1. **Check that the artifact files match the signed manifest:**
   ```bash
   sha256sum -c SHA256SUMS.txt
   ```
2. **Verify the OpenTimestamps Bitcoin proof (no installation required):**
   - Drag and drop `SHA256SUMS.txt` and `SHA256SUMS.txt.ots` onto **https://opentimestamps.org**
   - Or drag and drop `coset_csp_solvable_focused_v4.pdf` and `coset_csp_solvable_focused_v4.pdf.ots` directly onto **https://opentimestamps.org**
   - Or from the command line (`opentimestamps-client`):
     ```bash
     ots verify SHA256SUMS.txt.ots
     ```
3. **Verify the instant RFC 3161 UTC timestamp with standard OpenSSL:**
   ```bash
   openssl ts -verify -in SHA256SUMS.txt.tsr -data SHA256SUMS.txt -CAfile /etc/ssl/certs/ca-certificates.crt
   openssl ts -reply -in SHA256SUMS.txt.tsr -text
   ```
