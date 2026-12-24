# Cryptographic Timestamp Proof — paper_cohomological-k-consistency-group-csps (expanded-v5)

This document certifies the exact cryptographic SHA-256 fingerprint(s) of the artifact(s) listed below
at the stated UTC time(s), using zero-trust, independently verifiable third-party timestamping protocols.
Only 32-byte SHA-256 hashes left the author's workstation to obtain these proofs.

## Timestamp Status at a Glance
- **Certified Artifact / Version:** `paper_cohomological-k-consistency-group-csps (expanded-v5)`
- **Proof Package Generated:** `2026-12-24 01:28:21 UTC`
- **Manifest (`SHA256SUMS.txt`) SHA-256:** `451601595a1c0b4f0b4a747fda614481a899e004f6887b58b9f8df027b311b92`
- **RFC 3161 Trusted Timestamp (Instant UTC):** **VERIFIED — 2026-12-24 01:28:15 UTC** (signed by DigiCert, serial `0x788750AC7C87C8F3DEA76D3E040FF820`; verified locally with OpenSSL against system CA root bundle)
- **OpenTimestamps (Bitcoin Blockchain):** **Pending Bitcoin confirmation — submitted 2026-12-24 01:28 UTC** (4 public Bitcoin calendar(s) committed; Bitcoin block inclusion typically completes in 1–2 hours; not yet Bitcoin-confirmed)

## Certified Files & Exact SHA-256 Fingerprints
| File | Size (bytes) | SHA-256 |
|---|---:|---|
| `Goel_expanded_version_cohomological_k_consistency_decides_coset_csps_over_all_finite_solvable_groups_v5_frozen.pdf` | 1,248,116 | `ea8ec30dafb0ea12d94c8010e6c19f26e832e61b38ff788b518076ce7e48677c` |
| `Goel_expanded_version_cohomological_k_consistency_decides_coset_csps_over_all_finite_solvable_groups_v5_source.zip` | 112,164 | `4205a144cdcadba970c288124487e453cdd7387d07a50b207671c96d5109c9b6` |

## Cryptographic Proof Files in This Folder
- **RFC 3161 (`.tsr`):** `SHA256SUMS.txt.tsr` certifies `SHA256SUMS.txt` (SHA-256 `451601595a1c0b4f0b4a747fda614481a899e004f6887b58b9f8df027b311b92`) at **`2026-12-24 01:28:15 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **RFC 3161 (`.tsr`):** `Goel_expanded_version_cohomological_k_consistency_decides_coset_csps_over_all_finite_solvable_groups_v5_frozen.pdf.tsr` certifies `Goel_expanded_version_cohomological_k_consistency_decides_coset_csps_over_all_finite_solvable_groups_v5_frozen.pdf` (SHA-256 `ea8ec30dafb0ea12d94c8010e6c19f26e832e61b38ff788b518076ce7e48677c`) at **`2026-12-24 01:28:15 UTC`** via DigiCert (`http://timestamp.digicert.com`), status: **VERIFIED**.
- **OpenTimestamps (`.ots`):** `SHA256SUMS.txt.ots` certifies `SHA256SUMS.txt` (SHA-256 `451601595a1c0b4f0b4a747fda614481a899e004f6887b58b9f8df027b311b92`) — **Pending Bitcoin confirmation — submitted 2026-12-24 01:28 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).
- **OpenTimestamps (`.ots`):** `Goel_expanded_version_cohomological_k_consistency_decides_coset_csps_over_all_finite_solvable_groups_v5_frozen.pdf.ots` certifies `Goel_expanded_version_cohomological_k_consistency_decides_coset_csps_over_all_finite_solvable_groups_v5_frozen.pdf` (SHA-256 `ea8ec30dafb0ea12d94c8010e6c19f26e832e61b38ff788b518076ce7e48677c`) — **Pending Bitcoin confirmation — submitted 2026-12-24 01:28 UTC** (calendars: `https://alice.btc.calendar.opentimestamps.org`, `https://bob.btc.calendar.opentimestamps.org`, `https://btc.calendar.catallaxy.com`, `https://finney.calendar.eternitywall.com`).

## Public Links & Third-Party Web Archives
- **Zenodo:** https://zenodo.org/records/25585439
- **GitHub:** https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/tree/expanded-v5
- **Wayback Machine** (`https://zenodo.org/records/25585439`): `unavailable` (Best-effort ping did not complete within 6s (TimeoutError: The read operation timed out))
- **Wayback Machine** (`https://github.com/david44hello/paper_cohomological-k-consistency-group-csps/tree/expanded-v5`): `unavailable` (Best-effort ping did not complete within 6s (TimeoutError: The read operation timed out))
- **Software Heritage** (`https://github.com/david44hello/paper_cohomological-k-consistency-group-csps`): `accepted` -> https://archive.softwareheritage.org/browse/origin/directory/?origin_url=https%3A%2F%2Fgithub.com%2Fdavid44hello%2Fpaper_cohomological-k-consistency-group-csps (Save request status: accepted)

## How Anyone Can Independently Verify This Proof

1. **Check that the artifact files match the signed manifest:**
   ```bash
   sha256sum -c SHA256SUMS.txt
   ```
2. **Verify the OpenTimestamps Bitcoin proof (no installation required):**
   - Drag and drop `SHA256SUMS.txt` and `SHA256SUMS.txt.ots` onto **https://opentimestamps.org**
   - Or drag and drop `Goel_expanded_version_cohomological_k_consistency_decides_coset_csps_over_all_finite_solvable_groups_v5_frozen.pdf` and `Goel_expanded_version_cohomological_k_consistency_decides_coset_csps_over_all_finite_solvable_groups_v5_frozen.pdf.ots` directly onto **https://opentimestamps.org**
   - Or from the command line (`opentimestamps-client`):
     ```bash
     ots verify SHA256SUMS.txt.ots
     ```
3. **Verify the instant RFC 3161 UTC timestamp with standard OpenSSL:**
   ```bash
   openssl ts -verify -in SHA256SUMS.txt.tsr -data SHA256SUMS.txt -CAfile /etc/ssl/certs/ca-certificates.crt
   openssl ts -reply -in SHA256SUMS.txt.tsr -text
   ```
