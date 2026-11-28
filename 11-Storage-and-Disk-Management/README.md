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
