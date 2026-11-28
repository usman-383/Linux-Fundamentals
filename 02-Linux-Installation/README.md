# 02 — Linux Installation and Environments

## My Linux setup: Kali Linux
**Kali Linux is the primary distribution I use for this Linux learning journey.** I use it as my hands-on Linux environment for practicing commands, learning system administration, completing labs, and exploring security fundamentals.

The purpose of this module is to understand how Kali Linux and other Linux distributions can be installed and run. The installation methods below are general Linux options; the official Kali documentation is the main reference for my setup.

## Installation options
- **Bare metal:** install Kali Linux directly on a computer.
- **Virtual machine:** run Kali Linux as a guest operating system inside VirtualBox or VMware.
- **Live USB:** boot Kali Linux from a USB drive without installing it to the internal disk.
- **Dual boot:** install Kali Linux alongside another operating system and select one during startup.

## Important concepts
- **BIOS/UEFI:** firmware that initializes hardware and starts the boot process.
- **Bootloader:** software such as GRUB that loads the Linux kernel.
- **Partition:** a logical division of a storage device.
- **Filesystem:** the structure used to organize files and directories.
- **Mount point:** a directory where a filesystem becomes accessible.

## Simplified boot sequence
Firmware → bootloader → Linux kernel → initial userspace/system manager → services and login.

## Before installing Kali Linux
1. Back up important files.
2. Check the official Kali hardware and installation documentation.
3. Download Kali Linux from the official website.
4. Verify the downloaded image using the published checksum or signature instructions.
5. Identify the correct target disk and understand the partition layout before making changes.
6. Keep recovery media available.

## Official Kali Linux resources
- [Kali Linux downloads](https://www.kali.org/get-kali/)
- [Kali Linux installation documentation](https://www.kali.org/docs/installation/)
- [Kali Linux documentation](https://www.kali.org/docs/)

## Other Linux resources
- [Ubuntu downloads](https://ubuntu.com/download)
- [Ubuntu help](https://help.ubuntu.com/)

**Important:** Installing an operating system or changing partitions can erase data. Read each installation step carefully and make a verified backup before proceeding. For experimentation, a virtual machine and snapshot can provide a safer practice environment.
