# 02 — Linux Installation and Environments

## Installation options
- **Virtual machine:** Linux runs as a guest OS inside VirtualBox or VMware.
- **Live USB:** boot Linux from removable media without installing it internally.
- **Bare metal:** install Linux directly on the computer.
- **Dual boot:** install multiple operating systems and select one at startup.

## Important concepts
BIOS/UEFI initializes hardware; a bootloader such as GRUB starts the kernel; partitions divide storage; filesystems organize data; mount points make filesystems accessible.

## Simplified boot sequence
Firmware → bootloader → Linux kernel → initial userspace/system manager → services and login.

## Before installing
1. Back up important files.
2. Confirm hardware compatibility.
3. Verify downloaded images when checksums/signatures are provided.
4. Understand the target disk and partition layout.
5. Keep recovery media available.

## Official resources
- [Kali downloads](https://www.kali.org/get-kali/)
- [Ubuntu downloads](https://ubuntu.com/download)
- [Kali installation docs](https://www.kali.org/docs/installation/)
- [Ubuntu help](https://help.ubuntu.com/)

A virtual machine is a good starting point for experimentation. Take a snapshot before risky changes.
