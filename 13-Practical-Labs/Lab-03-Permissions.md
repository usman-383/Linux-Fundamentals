# Lab 03 — Permissions

## Objective
Understand permission bits and practice changing them on a test file.

## Tasks
```bash
mkdir -p ~/linux-labs/lab03
cd ~/linux-labs/lab03
printf '#!/usr/bin/env bash\necho Permission lab\n' > test.sh
ls -l test.sh
chmod 600 test.sh
ls -l test.sh
chmod u+x test.sh
ls -l test.sh
stat test.sh
```

## Questions
1. What does permission `600` mean?
2. What does `chmod u+x` change?
3. Why should you avoid setting every file to `777`?
