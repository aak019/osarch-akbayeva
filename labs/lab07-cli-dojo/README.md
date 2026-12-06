# Lab 7 — CLI dojo
Pair: Adiyana Akbayeva. Started: 17:14. Finished: 18:02. Used operating system: VMware Workstation (Windows). Used two console windows: one command prompt tab as administrator, and second as non-administrator.

Date reported by the guest: 06/12/2026. Times use the guest clock: pacific standard time.

| # | Challenge | Command | Time |
| --- | --- | --- | --- |
| 1 | Print the current folder | `cd` | 05:14 AM |
| 2 | Create the nested folders | `mkdir C:\dojo\a\b\c` | 05:16 AM |
| 3 | Write today's date to info.txt | `date /t > C:\dojo\info.txt` | 05:18 AM |
| 4 | Append the computer name and print the file | `>>C:\dojo\info.txt echo %COMPUTERNAME% & type C:\dojo\info.txt` | 05:22 AM |
| 5 | Print the home folder and computer name | `echo %USERPROFILE% & echo %COMPUTERNAME%` | 05:24 AM |
| 6 | List System32 net executables | `dir /b /a-d C:\Windows\System32\net*.exe` | 05:26 AM |
| 7 | Count System32 DLLs | `dir /b /a-d C:\Windows\System32\*.dll \| find /c /v ""` | 05:29 AM |
| 8 | Show IPv4 addresses and the default gateway | `ipconfig \| findstr /C:"IPv4 Address" /C:"Default Gateway"` | 05:30 AM |
| 9 | Show the adapter MAC address | `getmac /v /fo list` | 05:33 AM |
| 10 | Ping the default gateway twice | `ping -n 2 192.168.31.1` | 05:34 AM |
| 11 | Look up ubuntu.com and the DNS server | `nslookup ubuntu.com` | 05:36 AM |
| 12 | Trace the route to 8.8.8.8 with no lookups | `tracert -d -w 750 8.8.8.8` | 05:39 AM |
| 13 | Find the PID listening on port 135 | `netstat -ano \| findstr /R /C:":135  *[^ ]*  *LISTENING"` | 05:41 AM |
| 14 | Look up the program by PID | `tasklist /fi "PID eq 576"` | 05:43 AM |
| 15 | Start and end Notepad | `start "" /min notepad.exe & ping -n 4 127.0.0.1 >nul & taskkill /f /im notepad.exe` | 05:47 AM |
| 16 | List the services in svchost.exe | `tasklist /svc /fi "IMAGENAME eq svchost.exe"` | 05:49 AM |
| 17 | List recent files under C:\Windows\Logs | `forfiles /p C:\Windows\Logs /s /d +11/29/2026 /c "cmd /c if @isdir==FALSE echo @fdate @ftime @path"` | 05:51 AM |
| 18 | Show the system boot time | `systeminfo \| findstr /B /C:"System Boot Time:"` | 05:54 AM |
| 19 | Mirror the folder, skip text files, and log the run | `robocopy C:\dojo C:\dojo-copy /MIR /XF *.txt /LOG:C:\dojo\mirror.txt` | 05:56 AM |
| 20 | Verify protected system files | `sfc /verifyonly` | 06:02 AM |

## Read the help

- **17.** `forfiles /?` - the `/D` help explains that an explicit date prefixed with `+` selects files modified on or after that date. the cutoff was seven days before the guest date and `/S` searched subfolders
- **19.** `robocopy /?` - describes `/MIR` for mirroring the directory tree, `/XF *.txt` for excluding text files and `/LOG:` for saving the log

## Five hardest

[evidence/output-for-five-hardest.txt](evidence/output-for-five-hardest.txt) contains output of challenges 12, 13, 16, 17 and 19

## What did not work the first time


challenge 15 was repeated in the interactive windows session after notepad could not start in the background session.
challenge 17 listed the accessible logs. Windows denied access to `MeasuredBoot` and `SystemRestore`

## AI use
none
