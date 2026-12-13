# Lab 8 — Bandit 0–12, and my first bash script

Akbayeva (solo). Date: 13.12.2026. Used MacOS terminal to connect Ubuntu guest over ssh

## Levels



| Level | Command | Reasoning |
| --- | --- | --- |
| 0 → 1 | `cat readme` | the goal names `readme` in the home directory, so `cat` prints the contents directly |
| 1 → 2 | `cat ./-` | the `./` prefix makes `-` a file path because `cat -` reads standard input |
| 2 → 3 | `cat "./--spaces in this filename--"` | quotes keep the filename together and `./` stops the leading dashes from being read as an option |
| 3 → 4 | `ls -la inhere`<br>`find inhere -maxdepth 1 -type f -name '.*' -exec cat {} +` | the goal points to a hidden file so `ls -a` shows it and `find` reads the regular file whose name begins with a dot |
| 4 → 5 | `file inhere/*`<br>`cat inhere/-file07` | `file` identifies `-file07` as the only ASCII text file, so that is the file to read |
| 5 → 6 | `find inhere -type f -size 1033c ! -executable -exec file {} +`<br>`find inhere -type f -size 1033c ! -executable -exec cat {} +` | the filters select a non-executable regular file of 1.033 bytes, and `file` confirms its text before `cat` reads it |
| 6 → 7 | `find / -type f -user bandit7 -group bandit6 -size 33c -exec cat {} + 2>/dev/null` | file can be anywhere on the server, so `find` starts at `/` and matches the owner, group and exact size while hiding errors |
| 7 → 8 | `grep -w millionth data.txt` | the value is next to `millionth`, so matching that whole word returns the line containing it |
| 8 → 9 | `sort data.txt \| uniq -u` | sorting groups identical lines together so `uniq -u` can keep the one that appears once |
| 9 → 10 | `strings data.txt \| grep -E '={2,}'` | `strings` extracts readable text from the binary file and the equals signs identify the matching lines |
| 10 → 11 | `base64 -d data.txt` | the file is base64-encoded, so decoding it restores the original text |
| 11 → 12 | `tr 'A-Za-z' 'N-ZA-Mn-za-m' < data.txt` | rotating the uppercase and lowercase letters by another 13 positions reverses ROT13 |
| 12 → 13 | [reverse the hexdump and unpack each layer](#level-12-commands) | `xxd -r` restores the binary data, and each `file` result shows which decompressor or archive tool to use next. |

### Level 12 commands

```bash
workdir=$(mktemp -d)
cd "$workdir"
cp ~/data.txt .
xxd -r data.txt layer1
file layer1
gzip -dc layer1 > layer2
file layer2
bzip2 -dc layer2 > layer3
file layer3
gzip -dc layer3 > layer4
file layer4
tar -xf layer4
file data5.bin
tar -xf data5.bin
file data6.bin
bzip2 -dc data6.bin > layer7
file layer7
tar -xf layer7
file data8.bin
gzip -dc data8.bin > decoded.txt
file decoded.txt
cat decoded.txt
cd ~
rm -r -- "$workdir"
```

## The script

script opens an SSH session for the selected OverTheWire bandit level. From the lab folder `./scripts/bandit.sh 5` connects to level 5. Script checks for exactly one argument to catch missing or extra input, checks that it contains only digits, ensuring it is a whole number and checks that it falls within the labs range of 0 to 12. It replaces the repeated `ssh -p 2220 banditN@bandit.labs.overthewire.org` command used to log in to each level in the table, where `N` is the level number

## What did not work the first time

on level 2 `cat "--spaces in this filename--"` gave an `unexpected argument` error. The quotes kept the spaces together and adding `./` made `cat` do the leading dashes as part of path

## Evidence

[level 5 session](evidence/script-run-level-5.txt) with `whoami` returning `bandit5`.
[no-argument run](evidence/script-run-no-argument.txt) with the usage message and exit code 1.
[shellCheck run](evidence/shellcheck-clean.txt) with no findings and exit code 0.
