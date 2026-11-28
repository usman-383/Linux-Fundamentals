# Lab 05 — Process Management

## Objective
Inspect processes and understand process IDs and signals.

## Tasks
```bash
sleep 300 &
jobs
ps -ef | grep '[s]leep 300'
pgrep -a sleep
```

Stop only the test process you started:
```bash
jobs -l
kill %1
```

If the job number differs, use the correct job identifier. Confirm it stopped with `jobs` or `pgrep`.

## Questions
1. What is a PID?
2. What does `&` do at the end of a command?
3. Why should SIGTERM normally be tried before SIGKILL?
