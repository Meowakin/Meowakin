# Privacy hooks

This repository is public. These Git hooks refuse a commit that would publish
personal details. See `PROFILE-CONTEXT.md` for what never belongs here.

| Hook | When Git runs it | What it checks |
| --- | --- | --- |
| `pre-commit` | Before the commit is created | Lines added in the staged changes, plus file names that look like resumes or unreadable documents (`.pdf`, `.docx`) |
| `commit-msg` | After the message is written | The commit message |

Both use `privacy-check.sh`, which looks for two kinds of match:

- **Generic patterns**, committed here: email addresses and phone numbers.
- **Private patterns**, kept in a file **outside this repository**: your name,
  employers, customers, anything else specific to you.

## Why the private list lives outside the repo

A list of "things that must never be public" is itself a precise summary of
what you are hiding. Committing it, even to a file that is later deleted,
publishes it forever in Git history. A `.gitignore` entry would also work, but
one `git add -f` or a typo in the ignore rule undoes it. Keeping the file in
your home directory means it cannot be staged from this repo at all.

## Setup (once per clone)

1. Tell Git to use the hooks in this folder instead of `.git/hooks`:

   ```sh
   git config core.hooksPath .githooks
   ```

2. Create the private patterns file. On Windows, run this in Git Bash:

   ```sh
   mkdir -p ~/.config/meowakin
   touch ~/.config/meowakin/private-patterns.txt
   ```

3. Open that file and add one entry per line. Entries are plain text, matched
   case-insensitively anywhere in a line. Lines starting with `#` are comments.
   Add your name and its variants, employer and customer names, your city,
   and so on.

To keep the file somewhere else, set `PRIVACY_PATTERNS_FILE` to its path.

If the private file is missing, every commit is refused. That is deliberate:
a fresh clone should not be able to commit without the personal checks.

## When a commit is refused

The hook prints the file and the matching text. Remove it, `git add` again,
and commit again.

`git commit --no-verify` skips hooks entirely. Don't use it here: if the hook
is wrong, fix the hook in its own commit.

## Limits

Hooks run only on the machine where they are configured. They do not run for
edits made in the GitHub web editor, and they do not scan existing history.
