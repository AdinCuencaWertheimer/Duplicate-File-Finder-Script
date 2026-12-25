# Duplicate File Finder
A PowerShell utility that identifies duplicate files in the Windows Downloads folder using SHA-256 hashing.

## Overview
Duplicate files can consume unnecessary storage space and make file organization more difficult. This script recursively scans the Downloads directory, calculates SHA-256 hashes, and identifies files with matching hashes.

## Features
- Recursively scans the Downloads folder and its subdirectories.
- Calculates SHA-256 hashes for scanned files.
- Groups files with identical hashes.
- Logs files that cannot be accessed or read due to errors.

## How It Works
1. Locates the Downloads directory.
2. Scans files within the directory and its subdirectories.
3. Computes a SHA-256 hash for each accessible file.
4. Compares hashes to identify duplicate content.
5. Reports matching files and logs read errors.

## Technologies
- PowerShell
- Windows File System
- SHA-256 Hashing

## Compatibility
Designed for Windows systems with PowerShell support.

## Deletion Notice
This utility identifies and reports duplicate files. It does not automatically delete files.
