# Duplicate-File-Finder-Script
This script finds and lists duplicate files in your Downloads folder so you can clean up extra copies.

Script Analysis:
Duplicate files can take up significant storage space. This script recursively scans the Downloads folder, computes SHA-256 hashes for every file, and groups files with identical hashes as duplicates. Any files that fail to be read (due to permissions or errors) are also logged.

--
Uses Powershell & Batch
