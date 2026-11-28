# Lab 02 — File Management

## Objective
Create, copy, move, read, and remove practice files.

## Tasks
```bash
mkdir -p ~/linux-labs/lab02
cd ~/linux-labs/lab02
touch notes.txt
printf 'Linux practice\n' > notes.txt
cat notes.txt
cp notes.txt notes-copy.txt
mv notes-copy.txt renamed-notes.txt
ls -la
```

Inspect the files before cleanup. Remove only the two files created for this lab:
```bash
rm -- notes.txt renamed-notes.txt
```

## Questions
1. What is the difference between `cp` and `mv`?
2. What does `-p` do in `mkdir -p`?
3. What does `>` do?
