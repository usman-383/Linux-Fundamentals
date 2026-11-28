# 11 — Storage and Disk Management

## Inspect storage
```bash
lsblk -f
df -h
du -sh ~/Downloads
findmnt
blkid
```

## Concepts
- **Disk:** physical or virtual storage device.
- **Partition:** logical division of a disk.
- **Filesystem:** organizes files and directories on a volume.
- **Mount point:** directory where a filesystem is attached.
- **Swap:** storage used as an extension to memory management.

## Mounting
```bash
sudo mount DEVICE MOUNT_POINT
sudo umount MOUNT_POINT
```

Mounting and partitioning can affect data. Learn with a disposable virtual disk, not your primary drive. Never guess a device name; confirm it with `lsblk -f`. Back up important data before modifying partitions or filesystems.

## Kali Linux storage considerations

Security tool collections, virtual-machine snapshots, packet captures, and wordlists can consume significant disk space. Check available storage before installing large packages or downloading datasets:

```bash
df -h
df -i
lsblk -f
du -sh ~/Downloads 2>/dev/null
sudo apt clean
```

- `apt clean` clears downloaded package archives from APT's cache; it does not uninstall installed software.
- Review files before deleting them. Do not remove package databases or system directories to free space.
- If Kali runs in a virtual machine, the virtual disk may have a configured maximum size; expanding it can require separate host and guest steps.

Use a spare virtual disk for partitioning and filesystem labs. Never experiment on your main disk.
