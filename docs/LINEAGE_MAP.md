# Vision/2 v0.84 Beta B (1994-04-17) — Lineage Donor Map

## Donor Source Corpus
- **vis2orig**: `<bbs-archive>/vis2orig` — top directives: `{$R-,S-,I-,D-,F-,V-,B-,N-,L+,O+}` (24), `{$I-}` (10), `{$S-,R-,V-}` (6), `{$D-}` (6), `{$R-,S-,I-,D-,F+,V-,B-,N-,L+,O+}` (5)
- **vision83**: `<bbs-archive>/vision83` — top directives: `{$F+}` (3), `{$R-,S-,I-,D-,F+,V-,B-,N-,L+,O+}` (2), `{$R-,S-,F-,O-,I-,B-}` (1), `{$R-,S-,I-,D-,F+,V-,B-,N-}` (1), `{$R-,S-,I-,D-,F+,V-,B-,N-,L+}` (1)
- **forum21**: `<bbs-lineage>/ex_FORUM_forum21s` — top directives: `{$R-,S-,I-,D-,V-,B-}` (2), `{$F+}` (2), `{$I-}` (1), `{$R-,S-,I-,D+,V-,B-}` (1), `{$F-}` (1)
- **forum25**: `<bbs-lineage>/ex_FORUM_forum250` — top directives: `{$O+}` (26), `{$O-}` (6), `{$R-,S-,I-,V-,B-}` (3), `{$O+,F+}` (2), `{$F+}` (2)

## Resident & Main Program Units (16/37 with donor hits)

| Unit | Size | Strs | Suggested | Top Donor Units (hits / score) |
|------|-----:|-----:|-----------|--------------------------------|
| `VISION` | 1,328 | 6 | `VISION` | `vis2orig:VISION.PAS` (3 / 50.16), `vis2orig:CHATSTUF.PAS` (1 / 7.57), `vis2orig:WAITCALL.PAS` (1 / 7.57) |
| `RES00` | 1,200 | 0 | `—` | — |
| `RES01` | 656 | 0 | `—` | — |
| `RES02` | 2,912 | 0 | `—` | — |
| `RES03` | 6,304 | 33 | `MAINR2` | `vis2orig:MAINR2.PAS` (20 / 195.02), `vis2orig:EMAIL.PAS` (7 / 49.4), `vision83:MAINR2.PAS` (4 / 30.17) |
| `RES04` | 1,024 | 1 | `—` | `vis2orig:FEEDBACK.PAS` (1 / 5.1), `vis2orig:MAINR1.PAS` (1 / 5.1), `vis2orig:MAINR2.PAS` (1 / 5.1) |
| `RES05` | 1,872 | 4 | `FLAGS` | `vis2orig:FLAGS.PAS` (3 / 27.62), `vis2orig:CONFED.PAS` (1 / 5.94), `vis2orig:CONFIG.PAS` (1 / 5.94) |
| `RES06` | 27,728 | 37 | `SUBS2` | `vis2orig:SUBS2.PAS` (30 / 301.24), `vis2orig:OVERRET1.PAS` (5 / 21.69), `vis2orig:MYCOMMAN.PAS` (3 / 19.87) |
| `RES07` | 560 | 0 | `—` | — |
| `RES08` | 736 | 0 | `—` | — |
| `RES09` | 3,120 | 10 | `USERRET` | `vis2orig:USERRET.PAS` (10 / 85.01), `vision83:USERRET.PAS` (3 / 42.13), `forum21:USERRET.PAS` (3 / 42.13) |
| `RES10` | 784 | 2 | `—` | `vis2orig:EMAIL.PAS` (2 / 10.97), `vis2orig:FEEDBACK.PAS` (2 / 10.97), `vis2orig:MAILRET.PAS` (2 / 10.97) |
| `RES11` | 2,256 | 7 | `TEXTRET` | `vis2orig:TEXTRET.PAS` (3 / 21.79), `vis2orig:MYCOMMAN.PAS` (2 / 15.92), `vis2orig:EMAIL.PAS` (1 / 5.86) |
| `RES12` | 3,968 | 15 | `WINDOWS` | `vis2orig:WINDOWS.PAS` (15 / 117.78), `forum21:MAINMENU.PAS` (2 / 8.94), `forum25:MAINMENU.PAS` (2 / 8.94) |
| `RES13` | 592 | 0 | `—` | — |
| `RES14` | 10,368 | 28 | `SUBS1` | `vis2orig:SUBS1.PAS` (25 / 286.91), `forum21:SUBS1.PAS` (4 / 42.76), `forum25:SUBS1.PAS` (4 / 42.76) |
| `RES15` | 16,416 | 3 | `—` | — |
| `RES16` | 1,520 | 0 | `—` | — |
| `RES17` | 560 | 0 | `—` | — |
| `RES18` | 3,568 | 0 | `—` | — |
| `RES19` | 1,264 | 2 | `—` | `vis2orig:STATRET.PAS` (2 / 15.28), `vis2orig:MAINMENU.PAS` (1 / 8.69), `vis2orig:MSG_CONV.PAS` (1 / 6.6) |
| `RES20` | 1,152 | 0 | `—` | — |
| `RES21` | 1,376 | 7 | `MDOSIO` | `vis2orig:MDOSIO.PAS` (7 / 70.48) |
| `RES22` | 432 | 0 | `—` | — |
| `RES23` | 240 | 0 | `—` | — |
| `RES24` | 1,072 | 0 | `—` | — |
| `RES25` | 400 | 0 | `—` | — |
| `RES26` | 560 | 5 | `OVRCALL` | `vis2orig:OVRCALL.PAS` (4 / 72.13), `vision83:OVRCALL.PAS` (2 / 29.53), `vis2orig:FILESYS2.PAS` (1 / 6.37) |
| `RES27` | 960 | 10 | `CFGRT72` | `vis2orig:CFGRT72.PAS` (10 / 177.31), `vis2orig:CONFIGRT.PAS` (10 / 177.31), `vis2orig:CONV_STR.PAS` (1 / 6.61) |
| `RES28` | 368 | 3 | `—` | `vis2orig:DOSMEM.PAS` (2 / 26.33) |
| `RES29` | 16 | 0 | `—` | — |
| `RES30` | 1,856 | 0 | `—` | — |
| `RES31` | 64 | 0 | `—` | — |
| `RES32` | 976 | 0 | `—` | — |
| `RES33` | 496 | 5 | `OPEN` | `vis2orig:OPEN.PAS` (4 / 80.54) |
| `RES34` | 1,568 | 0 | `—` | — |
| `RES35` | 3,104 | 8 | `—` | — |

## FBOV Overlay Units (45/47 with donor hits)

| Unit | Size | Strs | Suggested | Top Donor Units (hits / score) |
|------|-----:|-----:|-----------|--------------------------------|
| `OVL00` | 10,113 | 97 | `INIT` | `vis2orig:INIT.PAS` (94 / 1565.68), `vision83:INIT.PAS` (11 / 152.29), `forum21:INIT.PAS` (10 / 146.5) |
| `OVL01` | 22,728 | 112 | `GETLOGIN` | `vis2orig:GETLOGIN.PAS` (77 / 837.18), `vision83:GETLOGIN.PAS` (7 / 49.63), `vis2orig:MAINMENU.PAS` (3 / 19.87) |
| `OVL02` | 12,704 | 44 | `WAITCALL` | `vis2orig:WAITCALL.PAS` (33 / 406.95), `vision83:WAITCALL.PAS` (5 / 52.58), `forum21:WAITCALL.PAS` (3 / 25.08) |
| `OVL03` | 7,233 | 10 | `NEWMAIN` | `vis2orig:NEWMAIN.PAS` (7 / 54.95), `vis2orig:DECRYPT.PAS` (1 / 7.24), `vis2orig:VISION.PAS` (1 / 4.34) |
| `OVL04` | 4,479 | 19 | `LOGIN2` | `vis2orig:LOGIN2.PAS` (19 / 171.96), `vis2orig:MAINMENU.PAS` (2 / 17.37), `vis2orig:GETLOGIN.PAS` (2 / 10.97) |
| `OVL05` | 22,590 | 109 | `MAINMENU` | `vis2orig:MAINMENU.PAS` (69 / 710.87), `vision83:MYCOMMAN.PAS` (26 / 235.93), `forum21:MAINMENU.PAS` (21 / 198.88) |
| `OVL06` | 4,096 | 22 | `FEEDBACK` | `vis2orig:FEEDBACK.PAS` (15 / 162.17), `vision83:OTHERS.PAS` (3 / 34.32), `forum21:MAINMENU.PAS` (3 / 34.32) |
| `OVL07` | 5,007 | 4 | `CHAT` | `vis2orig:CHAT.PAS` (4 / 71.25) |
| `OVL08` | 3,077 | 9 | `NODECHAT` | `vis2orig:NODECHAT.PAS` (8 / 117.12), `vis2orig:MYCOMMAN.PAS` (1 / 7.92), `vis2orig:SUBS2.PAS` (1 / 7.92) |
| `OVL09` | 3,759 | 11 | `USERLIST` | `vis2orig:USERLIST.PAS` (8 / 74.35) |
| `OVL10` | 19,077 | 73 | `NEW_FS` | `vis2orig:NEW_FS.PAS` (51 / 699.03), `vis2orig:FILEXFER.PAS` (15 / 140.11), `vision83:FILEXFER.PAS` (8 / 66.21) |
| `OVL11` | 6,819 | 35 | `FILESYS2` | `vis2orig:FILESYS2.PAS` (24 / 242.84), `vision83:FILEXFER.PAS` (8 / 76.06), `vis2orig:FILE3.PAS` (5 / 31.68) |
| `OVL12` | 3,733 | 8 | `FILESYS1` | `vis2orig:FILESYS1.PAS` (4 / 34.8), `vision83:FILEXFER.PAS` (1 / 9.24), `forum21:FILEXFER.PAS` (1 / 9.24) |
| `OVL13` | 2,040 | 7 | `FILESYS0` | `vis2orig:FILESYS0.PAS` (5 / 48.77), `vis2orig:FILE1.PAS` (3 / 24.76), `vis2orig:MOREXFER.INC` (3 / 24.76) |
| `OVL14` | 3,014 | 7 | `FILESORT` | `vis2orig:FILESORT.PAS` (5 / 37.95) |
| `OVL15` | 5,354 | 20 | `NUV` | `vis2orig:NUV.PAS` (15 / 224.85), `vis2orig:MAINMENU.PAS` (2 / 16.71), `vis2orig:GETLOGIN.PAS` (1 / 4.46) |
| `OVL16` | 3,930 | 24 | `BBSLIST` | `vis2orig:BBSLIST.PAS` (15 / 142.23), `vision83:MYCOMMAN.PAS` (4 / 32.53), `vis2orig:SUBS2.PAS` (2 / 9.02) |
| `OVL17` | 5,563 | 31 | `VOTING` | `vis2orig:VOTING.PAS` (14 / 155.51), `vision83:VOTING.PAS` (5 / 49.41), `forum21:VOTING.PAS` (4 / 42.9) |
| `OVL18` | 22,511 | 56 | `FILEXFER` | `vis2orig:FILEXFER.PAS` (41 / 485.89), `vis2orig:NEW_FS.PAS` (14 / 135.01), `vision83:FILEXFER.PAS` (5 / 53.68) |
| `OVL19` | 7,263 | 20 | `FILE3` | `vis2orig:FILE3.PAS` (10 / 72.98), `vis2orig:FILESYS2.PAS` (5 / 31.68), `vis2orig:FILEXFER.PAS` (1 / 4.13) |
| `OVL20` | 2,164 | 3 | `—` | `vis2orig:FILE1.PAS` (1 / 15.13), `vis2orig:FILE2.PAS` (1 / 15.13), `vis2orig:MOREXFER.INC` (1 / 15.13) |
| `OVL21` | 5,480 | 25 | `FILE1` | `vis2orig:FILE1.PAS` (17 / 192.9), `vis2orig:MOREXFER.INC` (8 / 90.35), `vis2orig:FILEXFER.PAS` (4 / 31.3) |
| `OVL22` | 1,794 | 2 | `—` | `vis2orig:FILE0.PAS` (1 / 9.63), `vis2orig:FILE3.PAS` (1 / 9.63), `vis2orig:FILEXFER.PAS` (1 / 9.63) |
| `OVL23` | 8,725 | 21 | `ARCHIVE` | `vis2orig:ARCHIVE.PAS` (10 / 116.61), `vis2orig:FILEXFER.PAS` (2 / 16.25), `vis2orig:MESS4.PAS` (2 / 12.84) |
| `OVL24` | 3,274 | 18 | `VIEWER` | `vis2orig:VIEWER.PAS` (5 / 49.48), `vision83:OVERRET1.PAS` (1 / 12.3) |
| `OVL25` | 10,546 | 53 | `EMAIL` | `vis2orig:EMAIL.PAS` (34 / 362.87), `vision83:EMAIL.PAS` (15 / 126.89), `forum21:EMAIL.PAS` (15 / 126.89) |
| `OVL26` | 2,266 | 9 | `GROUP1` | `vis2orig:GROUP1.PAS` (6 / 81.39), `vision83:EMAIL.PAS` (4 / 41.89), `forum21:EMAIL.PAS` (4 / 41.89) |
| `OVL27` | 2,183 | 14 | `GROUP` | `vis2orig:GROUP.PAS` (10 / 142.76), `vision83:EMAIL.PAS` (7 / 103.27), `forum21:EMAIL.PAS` (7 / 103.27) |
| `OVL28` | 470 | 0 | `—` | — |
| `OVL29` | 8,889 | 45 | `DOORS` | `vis2orig:DOORS.PAS` (34 / 320.35), `vision83:DOORS.PAS` (14 / 115.99), `forum21:DOORS.PAS` (14 / 115.99) |
| `OVL30` | 5,564 | 24 | `CONFIGUR` | `vis2orig:CONFIGUR.PAS` (20 / 220.36), `vision83:CONFIGUR.PAS` (2 / 12.54), `forum21:CONFIGUR.PAS` (2 / 12.54) |
| `OVL31` | 6,189 | 42 | `MESSSYS0` | `vis2orig:MESSSYS0.PAS` (18 / 187.8), `forum21:BULLETIN.PAS` (9 / 89.13), `forum25:BSPONSR.PAS` (9 / 89.13) |
| `OVL32` | 8,721 | 45 | `MYCOMMAN` | `vis2orig:MYCOMMAN.PAS` (30 / 310.12), `vis2orig:CONFIG.PAS` (5 / 29.86), `vis2orig:SUBS2.PAS` (3 / 19.87) |
| `OVL33` | 14,701 | 62 | `BULLETIN` | `vis2orig:BULLETIN.PAS` (39 / 508.94), `forum21:BULLETIN.PAS` (4 / 51.77), `vision83:BULLETIN.PAS` (3 / 44.54) |
| `OVL34` | 11,118 | 47 | `MESS4` | `vis2orig:MESS4.PAS` (30 / 436.17), `vis2orig:ARCHIVE.PAS` (2 / 12.84), `vision83:INIT.PAS` (2 / 12.84) |
| `OVL35` | 2,113 | 3 | `—` | — |
| `OVL36` | 2,588 | 10 | `MESS2` | `vis2orig:MESS2.PAS` (6 / 50.34) |
| `OVL37` | 2,630 | 9 | `MESS1` | `vis2orig:MESS1.PAS` (5 / 61.2), `forum21:BULLETIN.PAS` (2 / 23.39), `forum25:BULLETIN.PAS` (2 / 23.39) |
| `OVL38` | 4,353 | 14 | `MESS0` | `vis2orig:MESS0.PAS` (6 / 73.54), `vision83:BULLETIN.PAS` (1 / 11.58) |
| `OVL39` | 7,144 | 44 | `RUMORS` | `vis2orig:RUMORS.PAS` (37 / 396.64), `vision83:MYCOMMAN.PAS` (13 / 160.13), `vision83:GETLOGIN.PAS` (2 / 11.69) |
| `OVL40` | 4,420 | 17 | `OVER` | `vis2orig:OVER.PAS` (17 / 220.39), `vis2orig:TOPUSER.PAS` (17 / 220.39), `vis2orig:TOPTEN.PAS` (1 / 6.88) |
| `OVL41` | 2,428 | 5 | `—` | `vis2orig:PROTOCOL.PAS` (2 / 11.97), `vis2orig:CHATSTUF.PAS` (1 / 3.45), `vis2orig:FILE3.PAS` (1 / 3.45) |
| `OVL42` | 5,365 | 24 | `LINEEDIT` | `vis2orig:LINEEDIT.PAS` (17 / 206.0), `vision83:LINEEDIT.PAS` (11 / 141.72), `forum21:LINEEDIT.PAS` (11 / 141.72) |
| `OVL43` | 7,609 | 6 | `ANSIEDIT` | `vis2orig:ANSIEDIT.PAS` (3 / 28.72), `vis2orig:MYCOMMAN.PAS` (1 / 10.13) |
| `OVL44` | 13,193 | 39 | `OVERRET1` | `vis2orig:OVERRET1.PAS` (31 / 334.65), `vis2orig:OVER.PAS` (5 / 39.2), `vision83:OVERRET1.PAS` (3 / 36.87) |
| `OVL45` | 18,856 | 48 | `CHATSTUF` | `vis2orig:CHATSTUF.PAS` (41 / 588.09), `forum21:CHATSTUF.PAS` (4 / 62.05), `forum25:CHATSTUF.PAS` (4 / 62.05) |
| `OVL46` | 2,815 | 9 | `SUBSOVR` | `vis2orig:SUBSOVR.PAS` (9 / 62.5), `vis2orig:MAINMENU.PAS` (2 / 11.67), `vis2orig:OVERRET1.PAS` (2 / 11.67) |

## Top Routine Anchors (for Direct Drop-In & Diff)

### `RES03` (resident, 6,304 B) → suggested `MAINR2`
- `vis2orig:MAINR2.PAS:L248-275` **`sendmailto`** (8 hits) — `Would you like to be notified when`; `receives this? !`
- `vis2orig:MAINR2.PAS:L356-377` **`setupmodem`** (2 hits) — `Carrier detected; attempting connect`; `Initializing Modem - COM`
- `vis2orig:MAINR2.PAS:L151-229` **`GetTheTitle`** (3 hits) — `Message To All`; `Announcement`
- `vis2orig:MAINR2.PAS:L464-518` **`addnews`** (3 hits) — `Adding to the news`; `NEWS.MAP`
- `vis2orig:EMAIL.PAS:L438-473` **`addit`** (3 hits) — `Sending mail to`; `EMAIL.MAP`
- `vision83:MAINR2.PAS:L203-224` **`sendmailto`** (2 hits) — `Sending mail to`; `User not found.`

### `RES06` (resident, 27,728 B) → suggested `SUBS2`
- `vis2orig:SUBS2.PAS:L1977-2026` **`get_node_name`** (5 hits) — `receives the following message, he w`; `Send Multi-Node Message`
- `vis2orig:SUBS2.PAS:L290-335` **`waitforchar`** (3 hits) — `Logged off due to keyboard inactivit`; `Uh Oh! the punk DROPPED CARRIER!!!`
- `vis2orig:SUBS2.PAS:L951-972` **`Node_Listing`** (4 hits) — `MULTNODE.DAT`; `NODELIST.BOT`
- `vis2orig:SUBS2.PAS:L1953-1976` **`get_which_node`** (2 hits) — `Send a message to yourself?`; `Invalid Node #!`
- `vis2orig:SUBS2.PAS:L2278-2335` **`CheckPassword`** (3 hits) — `Password Attempt #`; `PASSWORD.ANS`
- `vis2orig:SUBS2.PAS:L1895-1931` **`Load_Emulation`** (3 hits) — `STRINGS.DAT`; `EMULATE.DAT`

### `RES09` (resident, 3,120 B) → suggested `USERRET`
- `vis2orig:USERRET.PAS:L231-261` **`delallmail`** (5 hits) — `ANNOUNCE.MAP`; `ANNOUNCE.TXT`
- `vis2orig:USERRET.PAS:L274-302` **`updateuserstats`** (2 hits) — `(Disabling temporary sysop powers)`; `STATUS.`
- `vis2orig:USERRET.PAS:L73-83` **`lookupuname`** (2 hits) — `* User Disappeared *`; `* Unknown *`
- `vision83:USERRET.PAS:L60-70` **`lookupuname`** (2 hits) — `* User Disappeared *`; `* Unknown *`
- `forum21:USERRET.PAS:L64-74` **`lookupuname`** (2 hits) — `* User Disappeared *`; `* Unknown *`

### `RES10` (resident, 784 B) → suggested `RES10`
- `vis2orig:EMAIL.PAS:L63-73` **`Readit`** (2 hits) — `EMAIL.TXT`; `EMAIL.MAP`
- `vis2orig:EMAIL.PAS:L259-283` **`autoreply`** (2 hits) — `EMAIL.TXT`; `EMAIL.MAP`
- `vis2orig:EMAIL.PAS:L284-297` **`write_to_file`** (2 hits) — `EMAIL.TXT`; `EMAIL.MAP`
- `vis2orig:EMAIL.PAS:L372-395` **`copymsg`** (2 hits) — `EMAIL.TXT`; `EMAIL.MAP`
- `vis2orig:EMAIL.PAS:L438-473` **`addit`** (2 hits) — `EMAIL.TXT`; `EMAIL.MAP`
- `vis2orig:EMAIL.PAS:L527-548` **`zippymail`** (2 hits) — `EMAIL.TXT`; `EMAIL.MAP`

### `RES11` (resident, 2,256 B) → suggested `TEXTRET`
- `vis2orig:MYCOMMAN.PAS:L1146-1170` **`Redo_Sig`** (2 hits) — `AUTOSIG.TXT`; `AUTOSIG.MAP`
- `vis2orig:MYCOMMAN.PAS:L1171-1211` **`Nuke_Sig`** (2 hits) — `AUTOSIG.TXT`; `AUTOSIG.MAP`
- `vis2orig:TEXTRET.PAS:L48-67` **`Return_AutoSig`** (2 hits) — `AUTOSIG.TXT`; `AUTOSIG.MAP`

### `RES12` (resident, 3,968 B) → suggested `WINDOWS`
- `vis2orig:WINDOWS.PAS:L197-332` **`Yes`** (15 hits) — `: -  Ctrl-F1 Toggles Local Output - `; `- Chat Requested:`
- `forum21:MAINMENU.PAS:L423-439` **`yourstatus`** (2 hits) — `Posted:`; `Calls:`
- `forum25:MAINMENU.PAS:L531-547` **`yourstatus`** (2 hits) — `Posted:`; `Calls:`
- `vision83:WINDOWS.PAS:L166-204` **`flash`** (2 hits) — `OutLock`; `InLock`
- `forum21:WINDOWS.PAS:L161-194` **`flash`** (2 hits) — `OutLock`; `InLock`
- `forum25:WINDOWS.PAS:L173-204` **`flash`** (2 hits) — `OutLock`; `InLock`

### `RES14` (resident, 10,368 B) → suggested `SUBS1`
- `vis2orig:SUBS1.PAS:L1038-1074` **`ExecuteWithSwap`** (5 hits) — `Unable to Swap Out ViSiON/2!`; `Insufficient memory to run`
- `vis2orig:SUBS1.PAS:L926-946` **`writereturnbat`** (4 hits) — `Type  RETURN  to return to ViSiON/2`; `RETURN.BAT`
- `vis2orig:SUBS1.PAS:L530-555` **`writelog`** (2 hits) — `system error: cannot write to log`; `SYSLOG`
- `vis2orig:SUBS1.PAS:L581-615` **`error`** (4 hits) — `was Online When`; `[0;36m:`

### `RES21` (resident, 1,376 B) → suggested `MDOSIO`
- `vis2orig:MDOSIO.PAS:L128-149` **`dos_check_error`** (7 hits) — `TOO MANY OPEN FILES`; `FILE NOT FOUND`

### `RES27` (resident, 960 B) → suggested `CFGRT72`
- `vis2orig:CFGRT72.PAS:L375-406` **`RightVer`** (7 hits) — `If you do not have a configuration c`; `not found!  Please run CONFIG.EXE to`
- `vis2orig:CONFIGRT.PAS:L335-366` **`RightVer`** (7 hits) — `If you do not have a configuration c`; `not found!  Please run CONFIG.EXE to`
- `vis2orig:CFGRT72.PAS:L407-430` **`ReadStrings`** (2 hits) — `STRINGS.DAT not found! Please run ST`; `STRINGS.DAT`
- `vis2orig:CONFIGRT.PAS:L367-390` **`ReadStrings`** (2 hits) — `STRINGS.DAT not found! Please run ST`; `STRINGS.DAT`

### `OVL00` (overlay, 10,113 B) → suggested `INIT`
- `vis2orig:INIT.PAS:L454-504` **`LoadErrorList`** (47 hits) — `207 Invalid floating point operation`; `151 Bad drive request struct length`
- `vis2orig:INIT.PAS:L179-219` **`isword`** (15 hits) — `You must have SHARE.EXE loaded to ru`; `Time per day has non-positive entrie`
- `vis2orig:INIT.PAS:L611-732` **`Message`** (10 hits) — `@ 505-622-6804.  This is a requireme`; `Opening SysOp Log/Daily Log Files...`
- `vis2orig:INIT.PAS:L543-588` **`loadsyslogdat`** (4 hits) — `SYSLOG.DAT file missing or invalid`; `SYSLOG.DAT entry not found: %`
- `vision83:INIT.PAS:L388-450` **`loadsyslogdat`** (3 hits) — `SYSLOG.DAT file missing or invalid`; `SYSLOG.DAT entry not found: %`
- `forum21:INIT.PAS:L255-300` **`loadsyslogdat`** (3 hits) — `SYSLOG.DAT file missing or invalid`; `SYSLOG.DAT entry not found: %`

### `OVL01` (overlay, 22,728 B) → suggested `GETLOGIN`
- `vis2orig:GETLOGIN.PAS:L1380-1548` **`Process`** (12 hits) — `PDMATRIX.ANS NOT FOUND! (Cr): *`; `No "STRING=" Command Found!`
- `vis2orig:GETLOGIN.PAS:L1155-1328` **`Error`** (15 hits) — `, is not within 100-200`; `"COMMAND=" not Found!`
- `vis2orig:GETLOGIN.PAS:L437-659` **`getoption`** (11 hits) — `New User Application`; `New User Config`
- `vis2orig:GETLOGIN.PAS:L1567-1857` **`InitUser`** (9 hits) — `/> SYSOP AUTOLOGIN <\`; `Logging into BBS`
- `vis2orig:GETLOGIN.PAS:L819-1022` **`NewUserScreen`** (6 hits) — `Password Attempt #`; `Unknown User!`
- `vis2orig:GETLOGIN.PAS:L355-436` **`CheckLocals`** (4 hits) — `was denied access because he is loca`; `NOLOCALS.ANS`

### `OVL02` (overlay, 12,704 B) → suggested `WAITCALL`
- `vis2orig:WAITCALL.PAS:L1101-1344` **`OffHook`** (12 hits) — `DOS 5.0 Task Switcher or Compatible`; `Windows (Real or Standard)`
- `vis2orig:WAITCALL.PAS:L300-315` **`CheckKermie`** (4 hits) — `Correct DSZLOG Setting is not found `; `Add line "SET DSZLOG=`
- `vis2orig:WAITCALL.PAS:L319-357` **`ShowBBS`** (4 hits) — `Wasted Image                (Beta)`; `505-622-6804`
- `vis2orig:WAITCALL.PAS:L47-77` **`suporterd`** (2 hits) — `Sorry, that baud rate is NOT support`; `Lock-Out Baud password: *`
- `vis2orig:WAITCALL.PAS:L981-1000` **`Execute`** (2 hits) — `Type in <EXIT> to return to ViSiON/2`; `CONFIG.EXE`
- `vis2orig:WAITCALL.PAS:L589-794` **`Place`** (3 hits) — `RING!! Answering...`; `Waiting...`

### `OVL03` (overlay, 7,233 B) → suggested `NEWMAIN`
- `vis2orig:NEWMAIN.PAS:L101-125` **`Load_Menu`** (4 hits) — `.MNU not found.`; `Input File:`
- `vis2orig:NEWMAIN.PAS:L575-680` **`Load_Original`** (2 hits) — `TIMESUP.ANS`; `EVENT.NOW`

### `OVL04` (overlay, 4,479 B) → suggested `LOGIN2`
- `vis2orig:LOGIN2.PAS:L273-335` **`One_Liners`** (5 hits) — `No one liners exist right now!`; `ONELINER.TOP`
- `vis2orig:LOGIN2.PAS:L213-272` **`ShowLastFive`** (4 hits) — `LASTFIVE.MID`; `LASTFIVE.BOT`
- `vis2orig:LOGIN2.PAS:L158-212` **`AlreadyVoted`** (4 hits) — `NEWUSERS.BOT`; `NEWUSERS.TOP`
- `vis2orig:LOGIN2.PAS:L103-113` **`show_automessage`** (3 hits) — `Auto Message by`; `AUTOMESS.MAP`
- `vis2orig:MAINMENU.PAS:L540-560` **`Auto_Message`** (2 hits) — `AUTOMESS.MAP`; `AUTOMESS.TXT`

### `OVL05` (overlay, 22,590 B) → suggested `MAINMENU`
- `vis2orig:MAINMENU.PAS:L903-923` **`delerrlog`** (6 hits) — `deleting error log!`; `Delete error log? !`
- `vis2orig:MAINMENU.PAS:L607-681` **`transfername`** (5 hits) — `Disabling temporary sysop powers...`; `Warning: You have`
- `vision83:MYCOMMAN.PAS:L373-434` **`transfername`** (5 hits) — `Disabling temporary sysop powers...`; `Warning: You have`
- `forum21:MAINMENU.PAS:L255-313` **`transfername`** (5 hits) — `Disabling temporary sysop powers...`; `Warning: You have`
- `forum25:MAINMENU.PAS:L363-421` **`transfername`** (5 hits) — `Disabling temporary sysop powers...`; `Warning: You have`
- `vis2orig:MAINMENU.PAS:L1350-1429` **`SystemStats`** (4 hits) — `Error: SYSSTATS.ANS missing!`; `Viewed System Status`

### `OVL06` (overlay, 4,096 B) → suggested `FEEDBACK`
- `vis2orig:FEEDBACK.PAS:L150-170` **`listfeedback`** (3 hits) — `#   Title                          A`; `pieces of feedback`
- `vis2orig:FEEDBACK.PAS:L323-379` **`init_feedback`** (4 hits) — `There is currently no feedback.`; `FEEDBACK.TXT`
- `vis2orig:FEEDBACK.PAS:L48-70` **`readnum`** (5 hits) — `Your feedback "`; `" was read...`
- `vision83:OTHERS.PAS:L1379-1427` **`listfeedback`** (2 hits) — `pieces of feedback`; `piece of feedback`
- `forum21:MAINMENU.PAS:L1034-1084` **`listfeedback`** (2 hits) — `pieces of feedback`; `piece of feedback`
- `forum25:MAINMENU.PAS:L1143-1208` **`listfeedback`** (2 hits) — `pieces of feedback`; `piece of feedback`

### `OVL07` (overlay, 5,007 B) → suggested `CHAT`
- `vis2orig:CHAT.PAS:L209-276` **`add_response_set`** (2 hits) — `Did you enjoy talking to a computer?`; `Script file error.  Line`

### `OVL08` (overlay, 3,077 B) → suggested `NODECHAT`
- `vis2orig:NODECHAT.PAS:L263-282` **`MultiNode_Chat`** (3 hits) — `Entered Multi-Node Chat`; `Exited Multi-Node Chat`

### `OVL09` (overlay, 3,759 B) → suggested `USERLIST`
- `vis2orig:USERLIST.PAS:L161-290` **`Ok_To_List`** (5 hits) — `Viewed User Listing`; `USERLIST.MID`
- `vis2orig:USERLIST.PAS:L65-87` **`ShowStats`** (3 hits) — `Greater Than`; `Less Than`

### `OVL10` (overlay, 19,077 B) → suggested `NEW_FS`
- `vis2orig:NEW_FS.PAS:L77-202` **`ShowUDRec`** (14 hits) — `|C1Filename/# to Edit (|C3Cr/|DE|C1)`; `Notice! This file is OFFLINE!`
- `vis2orig:NEW_FS.PAS:L420-538` **`AddBatch`** (5 hits) — `|C1Add to List (|C3Cr/|DE|C1):`; `Unable to move file on disk...`
- `vis2orig:NEW_FS.PAS:L1288-1325` **`Renamefile`** (4 hits) — `|C1File(s) to Rename (Cr/|C3|DE|C1):`; `Name already in use!`
- `vis2orig:FILEXFER.PAS:L266-301` **`DoHeader`** (5 hits) — `#.  Filename    Cost  U/L Date  X DL`; `FILETOP.ANS`
- `vis2orig:NEW_FS.PAS:L365-394` **`DoHeader`** (5 hits) — `#.  Filename    Cost  U/L Date  X DL`; `FILETOP.ANS`
- `vis2orig:NEW_FS.PAS:L628-655` **`DeleteFiles`** (2 hits) — `|C1File(s) to Delete (|C3Cr/|DE|C1):`; `Erase all files from disk?`

### `OVL11` (overlay, 6,819 B) → suggested `FILESYS2`
- `vis2orig:FILESYS2.PAS:L246-338` **`AddResidentFile`** (10 hits) — `Add it as offline anyways? !`; `File could not be opened.`
- `vis2orig:FILESYS2.PAS:L369-439` **`AddMultipleFiles`** (3 hits) — `Add Multiple Files By Wildcard`; `Reading in file Names...`
- `vision83:FILEXFER.PAS:L1290-1353` **`addmultiplefiles`** (3 hits) — `Add Multiple Files By Wildcard`; `Reading in file Names...`
- `vis2orig:FILESYS2.PAS:L339-368` **`SysopADD`** (3 hits) — `File cannot be opened.`; `Still Add File? !`
- `vis2orig:FILESYS2.PAS:L176-204` **`displayfile`** (4 hits) — `[READ-ONLY]`; `Directory`
- `vision83:FILEXFER.PAS:L1216-1261` **`addresidentfile`** (4 hits) — `VISION.EXE`; `CONFIG.BBS`

### `OVL12` (overlay, 3,733 B) → suggested `FILESYS1`
- `vis2orig:FILESYS1.PAS:L138-170` **`KillArea`** (2 hits) — `Area Deletion:`; `Deletion. !`
- `vis2orig:FILESYS1.PAS:L171-222` **`ReorderAreas`** (2 hits) — `Re-order Areas`; `TEMP$$$$`

### `OVL13` (overlay, 2,040 B) → suggested `FILESYS0`
- `vis2orig:FILE1.PAS:L101-147` **`ListAreas`** (3 hits) — `FILEAREA.BOT`; `FILEAREA.TOP`
- `vis2orig:FILESYS0.PAS:L20-52` **`ListAreas`** (3 hits) — `FILEAREA.BOT`; `FILEAREA.TOP`
- `vis2orig:MOREXFER.INC:L849-898` **`ListAreas`** (3 hits) — `FILEAREA.BOT`; `FILEAREA.TOP`
- `vis2orig:FILESYS0.PAS:L75-143` **`AskDeleteQuery`** (2 hits) — `s Upload Credit? !`; `File Deletion`

### `OVL14` (overlay, 3,014 B) → suggested `FILESORT`
- `vis2orig:FILESORT.PAS:L182-230` **`DoSort`** (5 hits) — `File Sorting...`; `Sort Complete`

### `OVL15` (overlay, 5,354 B) → suggested `NUV`
- `vis2orig:NUV.PAS:L161-184` **`Validate`** (3 hits) — `has enough NUV YES Votes; Validate H`; `was Validated via New User Voting...`
- `vis2orig:NUV.PAS:L185-202` **`AutoDelete`** (3 hits) — `was voted off the board and was auto`; `, he was voted off the board!!`
- `vis2orig:NUV.PAS:L373-398` **`NewScan`** (2 hits) — `Scanning New Users...`; `No New Users Found!`
- `vis2orig:NUV.PAS:L93-124` **`ListAccounts`** (3 hits) — `NUVLIST.BOT`; `NUVLIST.TOP`

### `OVL16` (overlay, 3,930 B) → suggested `BBSLIST`
- `vis2orig:BBSLIST.PAS:L180-211` **`ViewAnsi`** (5 hits) — `View Extended BBS Info`; `View Extended Info`
- `vis2orig:BBSLIST.PAS:L68-114` **`AddBBS`** (6 hits) — `Adding to BBS List`; `BBSLIST.DAT`
- `vis2orig:BBSLIST.PAS:L35-67` **`ListBBS`** (4 hits) — `BBSLIST.TOP`; `BBSLIST.MID`
- `vis2orig:BBSLIST.PAS:L212-264` **`Deletebbs`** (4 hits) — `Delete a BBS`; `BBSLIST.DAT`
- `vis2orig:BBSLIST.PAS:L121-179` **`ShowBBS`** (3 hits) — `Change an Entry`; `BBSANSI.TXT`

### `OVL17` (overlay, 5,563 B) → suggested `VOTING`
- `vis2orig:VOTING.PAS:L304-344` **`deltopic`** (2 hits) — `Adjusting user voting record...`; `Delete topic`
- `vision83:VOTING.PAS:L265-305` **`deltopic`** (2 hits) — `Adjusting user voting record...`; `Delete topic`
- `forum21:VOTING.PAS:L266-306` **`deltopic`** (2 hits) — `Adjusting user voting record...`; `Delete topic`
- `forum25:VOTING.PAS:L278-318` **`deltopic`** (2 hits) — `Adjusting user voting record...`; `Delete topic`
- `vis2orig:VOTING.PAS:L77-100` **`Listchoices`** (3 hits) — `VCHOICES.BOT`; `VCHOICES.MID`
- `vis2orig:VOTING.PAS:L197-212` **`ListTopics`** (3 hits) — `LISTVOTE.MID`; `LISTVOTE.BOT`

### `OVL18` (overlay, 22,511 B) → suggested `FILEXFER`
- `vis2orig:FILEXFER.PAS:L1358-1521` **`Error`** (4 hits) — `Sorry, an event is happening in a fe`; `Insufficient time to add this file t`
- `vis2orig:FILEXFER.PAS:L266-301` **`DoHeader`** (5 hits) — `#.  Filename    Cost  U/L Date  X DL`; `FILETOP.ANS`
- `vis2orig:NEW_FS.PAS:L365-394` **`DoHeader`** (5 hits) — `#.  Filename    Cost  U/L Date  X DL`; `FILETOP.ANS`
- `vis2orig:FILEXFER.PAS:L936-978` **`RemoveFromBatch`** (3 hits) — `No files currently tagged!`; `File [#] to Remove`
- `vis2orig:FILEXFER.PAS:L1522-1582` **`NewScanAll`** (2 hits) — `Newscanning All Tagged Areas`; `Invalid Date; Try Again...`
- `vis2orig:FILEXFER.PAS:L677-814` **`Ok_To_List`** (4 hits) — `This area is empty!`; `Newscan Aborted!`

### `OVL19` (overlay, 7,263 B) → suggested `FILE3`
- `vis2orig:FILE3.PAS:L152-228` **`Add_Rec`** (3 hits) — `Unsuccessful Upload:`; `ZIPLAB.BAT`
- `vis2orig:FILE3.PAS:L243-288` **`UnArchive`** (3 hits) — `FILE_ID.DIZ`; `PKUNZIP -o`
- `vis2orig:FILESYS2.PAS:L46-96` **`Unarchive`** (3 hits) — `FILE_ID.DIZ`; `PKUNZIP -o`
- `vis2orig:FILE3.PAS:L370-522` **`Get_Upload`** (2 hits) — `PRE-UP.ANS`; `Nobody`

### `OVL21` (overlay, 5,480 B) → suggested `FILE1`
- `vis2orig:FILE1.PAS:L384-464` **`Init_FileXfer`** (6 hits) — `No File Areas Exist!`; `File access denied.`
- `vis2orig:FILE1.PAS:L101-147` **`ListAreas`** (4 hits) — `[ Password Protected ]`; `FILEAREA.MID`
- `vis2orig:MOREXFER.INC:L849-898` **`ListAreas`** (4 hits) — `[ Password Protected ]`; `FILEAREA.MID`
- `vis2orig:FILEXFER.PAS:L1707-2018` **`SearchFile`** (4 hits) — `No File Areas Exist!`; `AREAINDX.`
- `vis2orig:FILE1.PAS:L65-100` **`GetAPath`** (2 hits) — `Unable to create directory`; `Directory created`
- `vis2orig:MESS0.PAS:L140-256` **`GetAPath`** (2 hits) — `Unable to create directory`; `Directory created`

### `OVL23` (overlay, 8,725 B) → suggested `ARCHIVE`
- `vis2orig:ARCHIVE.PAS:L571-769` **`DeleteFiles`** (9 hits) — `is not found online!`; `points, continue? !`
- `vision83:INIT.PAS:L81-150` **`isinteger`** (2 hits) — `PKUNZIP.EXE`; `PKZIP.EXE`

### `OVL24` (overlay, 3,274 B) → suggested `VIEWER`
- `vis2orig:VIEWER.PAS:L37-64` **`ListHelp`** (3 hits) — `Type any TEXT File`; `Moves Numbered Bar`
- `vis2orig:VIEWER.PAS:L95-149` **`WriteTop`** (2 hits) — `TRANS.`; `Trans.`

### `OVL25` (overlay, 10,546 B) → suggested `EMAIL`
- `vis2orig:EMAIL.PAS:L692-733` **`changen`** (5 hits) — `E - Edit User       R - Edit User Se`; `Q - Quit Scanning   S - Send Mail to`
- `vis2orig:EMAIL.PAS:L778-800` **`deleterange`** (5 hits) — `pieces of mail will be deleted!`; `Mass Delete Range`
- `vision83:EMAIL.PAS:L811-849` **`deleterange`** (3 hits) — `pieces of mail will be deleted!`; `Mass Mail Delete`
- `forum21:EMAIL.PAS:L782-820` **`deleterange`** (3 hits) — `pieces of mail will be deleted!`; `Mass Mail Delete`
- `forum25:EMAIL.PAS:L812-850` **`deleterange`** (3 hits) — `pieces of mail will be deleted!`; `Mass Mail Delete`
- `vis2orig:EMAIL.PAS:L372-395` **`copymsg`** (5 hits) — `Notify you when`; `reads this? !`

### `OVL26` (overlay, 2,266 B) → suggested `GROUP1`
- `vis2orig:GROUP1.PAS:L184-206` **`addbylevel`** (2 hits) — `Let in all people over level: &`; `Sorry, group is full!`
- `vis2orig:GROUP1.PAS:L166-183` **`setcreator`** (2 hits) — `Enter new creator: &`; `User not found!`
- `vis2orig:GROUP1.PAS:L126-157` **`removemembernum`** (2 hits) — `Member removed.`; `User not found!`
- `vision83:EMAIL.PAS:L986-1017` **`removemembernum`** (2 hits) — `Member removed.`; `User not found!`
- `forum21:EMAIL.PAS:L957-988` **`removemembernum`** (2 hits) — `Member removed.`; `User not found!`
- `forum25:EMAIL.PAS:L987-1018` **`removemembernum`** (2 hits) — `Member removed.`; `User not found!`

### `OVL27` (overlay, 2,183 B) → suggested `GROUP`
- `vis2orig:GROUP.PAS:L118-131` **`addmember`** (2 hits) — `That person is already a member!`; `Sorry, group is full!`
- `vision83:EMAIL.PAS:L483-496` **`addmember`** (2 hits) — `That person is already a member!`; `Sorry, group is full!`
- `forum21:EMAIL.PAS:L455-468` **`addmember`** (2 hits) — `That person is already a member!`; `Sorry, group is full!`
- `forum25:EMAIL.PAS:L484-497` **`addmember`** (2 hits) — `That person is already a member!`; `Sorry, group is full!`
- `vis2orig:GROUP.PAS:L174-206` **`getgroupnum`** (2 hits) — `Sorry, you may not access that group`; `Group not found!`
- `vision83:EMAIL.PAS:L539-571` **`getgroupnum`** (2 hits) — `Sorry, you may not access that group`; `Group not found!`

### `OVL29` (overlay, 8,889 B) → suggested `DOORS`
- `vis2orig:DOORS.PAS:L321-413` **`opendoor`** (11 hits) — `You may not specify pipes in door pa`; `Welcome back to`
- `vision83:DOORS.PAS:L167-240` **`opendoor`** (7 hits) — `You may not specify pipes in door pa`; `Opening door:`
- `forum21:DOORS.PAS:L166-237` **`opendoor`** (7 hits) — `You may not specify pipes in door pa`; `Opening door:`
- `forum25:DOORS.PAS:L169-241` **`opendoor`** (7 hits) — `You may not specify pipes in door pa`; `Opening door:`
- `vis2orig:DOORS.PAS:L493-554` **`init_doors`** (2 hits) — `The sysop has disabled doors.`; `No doors exist right now!`
- `vis2orig:DOORS.PAS:L206-213` **`getdoorinfo`** (3 hits) — `Please enter a description of this d`; `DOOR.TXT`

### `OVL30` (overlay, 5,564 B) → suggested `CONFIGUR`
- `vis2orig:CONFIGUR.PAS:L117-147` **`GetPrompt`** (6 hits) — `ATTEMPTED TO HACK YOUR SYSTEM!`; `Prompt Configuration...`
- `vis2orig:CONFIGUR.PAS:L430-593` **`DoColor`** (9 hits) — `(Classified)`; `- Disabled -`
- `vis2orig:CONFIGUR.PAS:L618-895` **`AlterNate`** (7 hits) — `- Disabled -`; `Forget It!`
- `vis2orig:CONFIGUR.PAS:L28-39` **`writecolorstr`** (2 hits) — `Highlighted`; `Blinking`
- `vision83:CONFIGUR.PAS:L74-86` **`writecolorstr`** (2 hits) — `Highlighted`; `Blinking`
- `forum21:CONFIGUR.PAS:L75-86` **`writecolorstr`** (2 hits) — `Highlighted`; `Blinking`

### `OVL31` (overlay, 6,189 B) → suggested `MESSSYS0`
- `vis2orig:MESSSYS0.PAS:L453-488` **`orderboards`** (4 hits) — `Not found!  Please re-enter...`; `Re-order sub-boards`
- `vis2orig:MESSSYS0.PAS:L252-389` **`GetS`** (3 hits) — `Save this to disk? !`; `Area Editor:`
- `vision83:BULLETIN.PAS:L1213-1278` **`orderboards`** (2 hits) — `Not found!  Please re-enter...`; `Re-order sub-boards`
- `forum21:BULLETIN.PAS:L1272-1305` **`orderboards`** (2 hits) — `Not found!  Please re-enter...`; `Re-order sub-boards`
- `forum25:BSPONSR.PAS:L425-458` **`orderboards`** (2 hits) — `Not found!  Please re-enter...`; `Re-order sub-boards`
- `vis2orig:MESSSYS0.PAS:L132-166` **`writeuser`** (3 hits) — `List A)ll users who have access, or `; `Level=`

### `OVL32` (overlay, 8,721 B) → suggested `MYCOMMAN`
- `vis2orig:MYCOMMAN.PAS:L952-996` **`Assign_Color`** (7 hits) — `Critical File Missing :`; `EXAMPLE_COLOR=`
- `vis2orig:MYCOMMAN.PAS:L1215-1268` **`Return_Actual_Loc`** (6 hits) — `Emulation Selection #`; `does not exist.`
- `vis2orig:MYCOMMAN.PAS:L1146-1170` **`Redo_Sig`** (4 hits) — `Changed Auto-Signature`; `Auto-Signature`
- `vis2orig:MYCOMMAN.PAS:L716-867` **`ListConferences`** (4 hits) — `Message Conference #1`; `File Conference #1`
- `vis2orig:MYCOMMAN.PAS:L1000-1028` **`Add`** (3 hits) — `ViSiON/2 BBS Software "The ReVision"`; `Crimson Blade`
- `vis2orig:MYCOMMAN.PAS:L32-67` **`TextToFile`** (3 hits) — `Message From :`; `Message To   :`

### `OVL33` (overlay, 14,701 B) → suggested `BULLETIN`
- `vis2orig:BULLETIN.PAS:L875-1092` **`ShowStuff`** (10 hits) — `Started Message NewScan; (Conf:`; `ALL Areas in Conference`
- `vis2orig:BULLETIN.PAS:L441-796` **`PlaceBar`** (9 hits) — `[S]Next Sub-board       [/]Toggle Au`; `[D]elete Message        [P]ost a Mes`
- `vis2orig:BULLETIN.PAS:L88-131` **`Pick_Header`** (10 hits) — `MSGHDR.ANS not found!.. please notif`; `All Around Swell Guy`
- `vis2orig:BULLETIN.PAS:L19-53` **`CheckChars`** (3 hits) — `You did not recieve credit for that `; `BADPOST.ANS`
- `vis2orig:BULLETIN.PAS:L54-85` **`ConfigMsgHeader`** (3 hits) — `-/- Classified -/-`; `MSGHDR.`

### `OVL34` (overlay, 11,118 B) → suggested `MESS4`
- `vis2orig:MESS4.PAS:L532-607` **`Check`** (11 hits) — `.QWK CONTROL.DAT MESSAGES.DAT DOOR.I`; `Transfer unsuccessful! Try Again? !`
- `vis2orig:MESS4.PAS:L232-377` **`Nuke`** (10 hits) — `Uh Oh.. This Reply packet was not cr`; `QWK Reply Packet Processor`
- `vis2orig:MESS4.PAS:L400-411` **`Create_Door`** (5 hits) — `SYSTEM = ViSiON/2 vo.84`; `VERSION = vo.84`
- `vis2orig:MESS4.PAS:L608-623` **`GetMaxQwk`** (2 hits) — `Maximum QWK Messages per Area`; `No Limit.`
- `vis2orig:MESS4.PAS:L412-444` **`Create_Control`** (3 hits) — `Not Applicable`; `CONTROL.DAT`
- `vis2orig:ARCHIVE.PAS:L571-769` **`DeleteFiles`** (2 hits) — `PKUNZIP.EXE`; `PKZIP.EXE`

### `OVL36` (overlay, 2,588 B) → suggested `MESS2`
- `vis2orig:MESS2.PAS:L20-65` **`listboards`** (3 hits) — `MSGAREA.BOT`; `MSGAREA.MID`
- `vis2orig:MESS2.PAS:L179-204` **`nextsubboard`** (2 hits) — `This is the`; `sub-board!`

### `OVL37` (overlay, 2,630 B) → suggested `MESS1`
- `vis2orig:MESS1.PAS:L69-132` **`listbuls`** (2 hits) — `#    Title                        Au`; `Title Listing`
- `vis2orig:MESS1.PAS:L150-187` **`killbul`** (3 hits) — `Bulletin Deletion`; `Bulletin deleted.`
- `forum21:BULLETIN.PAS:L716-747` **`killbul`** (2 hits) — `Bulletin Deletion`; `Bulletin deleted.`
- `forum25:BULLETIN.PAS:L735-770` **`killbul`** (2 hits) — `Bulletin Deletion`; `Bulletin deleted.`

### `OVL38` (overlay, 4,353 B) → suggested `MESS0`
- `vis2orig:MESS0.PAS:L140-256` **`GetAPath`** (6 hits) — `Cannot be less than 10!`; `Creating Area Number:`

### `OVL39` (overlay, 7,144 B) → suggested `RUMORS`
- `vis2orig:RUMORS.PAS:L349-419` **`matchtitle`** (6 hits) — `Sorry, that rumor title already exis`; `Sorry, there are too many rumors now`
- `vis2orig:RUMORS.PAS:L235-301` **`listrumors`** (5 hits) — `#   Title                         Da`; `There are no Rumors!`
- `vis2orig:RUMORS.PAS:L25-116` **`ThisDay`** (8 hits) — `BIRTHDAY.BOT`; `BIRTHDAY.TOP`
- `vis2orig:RUMORS.PAS:L493-535` **`searchfortext`** (4 hits) — `Search for Text in all Rumors`; `Enter Text to search for:`
- `vision83:MYCOMMAN.PAS:L1137-1218` **`searchfortext`** (4 hits) — `Search for Text in all Rumors`; `Enter Text to search for:`
- `vis2orig:RUMORS.PAS:L141-211` **`ShowForms`** (8 hits) — `Completed..`; `Incomplete!`

### `OVL40` (overlay, 4,420 B) → suggested `OVER`
- `vis2orig:OVER.PAS:L162-241` **`ShadowBox`** (14 hits) — `Top Five Post/Call Ratios`; `Lowest Five Downloaders K`
- `vis2orig:TOPUSER.PAS:L146-212` **`ShadowBox`** (14 hits) — `Top Five Post/Call Ratios`; `Lowest Five Downloaders K`

### `OVL42` (overlay, 5,365 B) → suggested `LINEEDIT`
- `vis2orig:LINEEDIT.PAS:L105-111` **`userissure`** (2 hits) — `Warning!  Message will be erased!`; `Confirm? !`
- `vis2orig:LINEEDIT.PAS:L343-369` **`getline`** (2 hits) — `Sorry, message is full!`; `3 lines left!`
- `vision83:LINEEDIT.PAS:L344-370` **`getline`** (2 hits) — `Sorry, message is full!`; `3 lines left!`
- `forum21:LINEEDIT.PAS:L340-366` **`getline`** (2 hits) — `Sorry, message is full!`; `3 lines left!`
- `forum25:LINEEDIT.PAS:L353-379` **`getline`** (2 hits) — `Sorry, message is full!`; `3 lines left!`

### `OVL44` (overlay, 13,193 B) → suggested `OVERRET1`
- `vis2orig:OVERRET1.PAS:L1238-1300` **`infoform`** (8 hits) — `Sysop: To make an information form, `; `You have already filled out form #`
- `vis2orig:OVERRET1.PAS:L1201-1237` **`showlastcallers`** (5 hits) — `Viewed Recent Callers`; `LASTCALL.TOP`
- `vision83:OVERRET1.PAS:L253-329` **`infoform`** (3 hits) — `Sysop: To make an information form, `; `Filled out on:`
- `vis2orig:OVERRET1.PAS:L609-694` **`View_Forms`** (3 hits) — `USEREDIT.NFO not found.`; `View Infoforms`
- `forum21:OVERRET1.PAS:L474-519` **`infoform`** (2 hits) — `Sysop: To make an information form, `; `Filled out on:`
- `forum25:OVERRET1.PAS:L485-530` **`infoform`** (2 hits) — `Sysop: To make an information form, `; `Filled out on:`

### `OVL45` (overlay, 18,856 B) → suggested `CHATSTUF`
- `vis2orig:CHATSTUF.PAS:L660-781` **`DoXyLocation`** (14 hits) — `SysOp: You need a screen called CHAT`; `This is required for a Chat Screen!`
- `vis2orig:CHATSTUF.PAS:L257-309` **`PrintF`** (6 hits) — `Enter Full Path and Filename To Prin`; `Show File to User Online?`
- `vis2orig:CHATSTUF.PAS:L226-256` **`ChooseUser`** (4 hits) — `Enter User Name/Number to Edit [L]is`; `You a have a total of`
- `vis2orig:CHATSTUF.PAS:L351-386` **`hangupyn`** (3 hits) — `<CR> = Sorry, The System is going do`; `Enter Text to explain disconnection`
- `vis2orig:CHATSTUF.PAS:L310-334` **`Execute`** (2 hits) — `Enter Full Path and Filename to Run`; `Execute File Procedure`
- `vis2orig:CHATSTUF.PAS:L408-479` **`ChatBar`** (2 hits) — `ViSiON/2 Chat  [^Z] Toggles Crazy Co`; `Chat Screen (1-999):`

### `OVL46` (overlay, 2,815 B) → suggested `SUBSOVR`
- `vis2orig:SUBSOVR.PAS:L217-287` **`showone`** (5 hits) — `FORMS.MAP`; `No answer`
- `vis2orig:SUBSOVR.PAS:L52-79` **`UpdateNode`** (2 hits) — `MULTNODE.DAT`; `Browsing..`
- `vis2orig:MAINMENU.PAS:L1576-1603` **`removeallforms`** (2 hits) — `FORMS.MAP`; `FORMS.TXT`
- `vis2orig:OVERRET1.PAS:L1238-1300` **`infoform`** (2 hits) — `FORMS.MAP`; `FORMS.TXT`
- `vis2orig:USERRET.PAS:L231-261` **`delallmail`** (2 hits) — `FORMS.MAP`; `FORMS.TXT`
