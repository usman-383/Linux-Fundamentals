# Project 03 — User Management Helper

## Goal
Design an interactive helper for an administrator to create a user and optionally add that user to an existing group.

## Requirements
- Require administrator privileges.
- Validate the username.
- Check whether the user already exists.
- Ask for confirmation before making changes.
- Use trusted tools such as `adduser` or `useradd`.
- Log actions without recording passwords.
- Handle errors and explain the result.

## Safety
Develop and test inside a disposable VM. Do not silently create accounts, change passwords, or grant administrative access. Require explicit confirmation for privileged actions.
