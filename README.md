# NSWP4TC

**A full-screen file manager for the Tatung Einstein TC01 running XtalDOS**

NSWP4TC lists, copies, renames, deletes, views, prints and squeezes files. It is made for the Einstein's 40-column screen and uses the Einstein's drive numbers (`0:` to `3:`).

It is an unofficial, modified version of **NSWP by Dave Rand**, the classic CP/M file utility from 1983, and is published with his kind permission.

<img src="screenshots/NSWP4TC_start_screen.png" alt="Main screen with the file list" width="480">

**Contents:** [Installation](#installation) · [Quick start](#quick-start) · [Tour with screenshots](#tour-with-screenshots) · [More functions](#more-functions) · [Key reference](#key-reference) · [Known limits](#known-limits) · [Changes from NSWP](#changes-from-nswp) · [Source code](#source-code) · [Copyright and licence](#copyright-and-licence)

## Installation

You need a Tatung Einstein TC01, or an emulator, with XtalDOS and a 40-column screen. NSWP4TC calls the Einstein ROM (MOS) directly, so it does not run properly on other CP/M computers.

There are two ways to get it. Both contain the same two files.

### Option 1: single files

| File | Contents |
|---|---|
| [`NSWP4TC.COM`](NSWP4TC.COM) | the program |
| [`README.ASC`](manual/README.ASC) | the manual, formatted for the 40-column screen |

Open each file on GitHub and click **Download raw file**. Then copy both to an Einstein disk or into a disk image with the tool you normally use. Transfer them as binary files, without any conversion.

### Option 2: disk image

| File | Contents |
|---|---|
| [`NSWP4TC.DSK`](NSWP4TC.DSK) | Einstein disk image with `NSWP4TC.COM` and `README.ASC` |

The image has the standard Einstein format (Extended DSK, 40 tracks, single-sided, 10 sectors of 512 bytes, 200K).

It is a **data disk without XtalDOS, so you cannot boot from it**. Start the Einstein with your own XtalDOS disk in drive 0 and put the image in drive 1:

```
1:
NSWP4TC
```

To install the program permanently, copy it to your system disk: select `NSWP4TC.COM`, press `C` and enter `0`.

## Quick start

```
NSWP4TC          show all files
NSWP4TC *.XBS    show only these files
```

1. Move the bar with the cursor keys.
2. Press a letter to run a function, such as `C` to copy or `V` to view.
3. Tag several files with `T` to copy, delete or squeeze them in one go.
4. Press `?` for help and `X` to return to DOS.

## Tour with screenshots

> **Note for NSWEEP and NSWP users:** some keys work differently from the original programs.
>
> | Key | NSWEEP / NSWP | NSWP4TC |
> |---|---|---|
> | `C` | copy the current file | copy all tagged files, or the current file if none are tagged |
> | `D` | delete the current file | **delete all tagged files**, or the current file if none are tagged |
> | `E` | erase tagged or untagged files | not used, see `D` |
> | `F` | next file (1.96), find file (2.07) | free space on a drive; find is not implemented yet |
> | `L` | log new disk/user | not used, see `S` |
> | `M` | copy tagged files | tag files by pattern |
> | `S` | free space on a drive | switch drive/user |
> | `W` | tag files by pattern (2.07) | filter the list |
> | `Y` | set file status (2.07) | verify on/off; use `O` for read-only |

### Main screen

<img src="screenshots/NSWP4TC_start_screen.png" alt="Main screen" width="480">

The lines above the list show:

- the current drive, the active filter (`*.*` means all files) and the free space
- the number and total size of the files, and of the tagged files
- whether [verify](#verify-y) is on or off

Each row shows the file name and size. These marks can appear:

| Mark | Meaning |
|---|---|
| `>` | current file |
| `*` | tagged |
| `#` | already copied |
| `R/O` | read-only file |

The cursor keys move the bar and change the page. Space goes to the next file and `B` to the previous one. The two lines at the bottom list the most important keys.

### Help (`?`)

<img src="screenshots/NSWP4TC_general_help.png" alt="Help page with all keys" width="480">

`?` shows all keys on one page.

### Filter the list (`W`)

<img src="screenshots/NSWP4TC_filter_on_type.png" alt="List filtered to COM files" width="480">

`W` limits the list to files that match a pattern. Here `*.COM` leaves only the programs on drive 0. The active filter is shown next to the drive number. Press `W` and then Enter to show all files again.

You can add a drive to the pattern: `1:*.TXT` switches to drive 1 and shows only its text files.

### Tag files by pattern (`M`)

<img src="screenshots/NSWP4TC_tag_by_type.png" alt="All XBS files tagged" width="480">

`M` tags all files in the list that match a pattern. In the picture `*.XBS` has tagged the Xtal BASIC programs. Files that were already tagged stay tagged, so you can use `M` several times with different patterns.

### Copy one file (`C`)

<img src="screenshots/NSWP4TC_copy_single_file_w_conext_help.png" alt="Copy prompt for a single file" width="480">

If no files are tagged, `C` copies the current file. Enter the destination, or `?` for the copy help. Enter alone cancels.

### Copy help (`C`, then `?`)

<img src="screenshots/NSWP4TC_copy_help.png" alt="Help page for the copy destination" width="480">

The destination has the form `drv</usr><:fname>`. The parts in angle brackets are optional:

| Input | Result |
|---|---|
| `1` | drive 1 |
| `1/3` | drive 1, user area 3 |
| `1:NEW.XBS` | drive 1, new name |
| `1/3:NEW.XBS` | drive 1, user area 3, new name |
| `NEW.XBS` | same drive, new name |
| `1:*.BAK` | drive 1, same name with a new file type |

After the help page you return to the copy prompt.

### Copy tagged files (`C`)

<img src="screenshots/NSWP4TC_copy_tagged_files.png" alt="Copying three tagged files" width="480">

If files are tagged, `C` copies all of them. Enter only the drive and, if needed, the user area. The files keep their names. Copied files are marked with `#`, and `A` tags them again, for example to copy them to a second disk.

If a file already exists at the destination, NSWP4TC asks first:

| Key | Action |
|---|---|
| `Y` | overwrite this file |
| `N` | skip this file |
| `A` | overwrite all |
| `X` | stop |

### View a text file (`V`)

<img src="screenshots/NSWP4TC_text_viewer.png" alt="README.ASC in the text viewer" width="480">

`V` shows a text file. Space moves on by one line, Enter by one page, and Ctrl+X stops. Squeezed text files are unpacked on the fly.

Files of the types `.COM`, `.PIC`, `.XBS` and `.BBC` are not text, so `V` refuses them. Use the hex viewer instead.

### View any file in hex (`H`)

<img src="screenshots/NSWP4TC_hex_viewer.png" alt="Hex viewer" width="480">

`H` shows any file in blocks of 128 bytes, with the address, the hex values and the readable characters. Space goes to the next block, `B` goes back and `X` leaves the viewer.

### Squeeze files (`Q`)

<img src="screenshots/NSWP4TC_squeezing.png" alt="Squeezing README.ASC" width="480">

`Q` followed by `S` packs the tagged files, or the current file if none are tagged. In the picture `README.ASC` shrinks from 5K to 3K.

- The second letter of the file type becomes `Q`, so `README.ASC` becomes `README.AQC`. The original file is kept.
- If the packed file already exists, NSWP4TC names it and asks before overwriting.
- With verify on, every packed file is unpacked again as a test.
- Files that would not get smaller are skipped with the message `no gain`. This is normal for very small files, because every packed file also contains its decoding table.

`Q` followed by `U` unpacks files again. The format is the classic CP/M "SQ" format, so other CP/M tools can read the files too. Packing large files takes a while.

## More functions

### Tagging

| Key | Function |
|---|---|
| `T` / `U` | tag / untag the current file and move on |
| `+` / `-` | tag / untag all files in the list |
| `I` | invert the tags |
| `A` | tag copied files again |

### Delete (`D`)

`D` deletes all tagged files, or the current file if none are tagged. NSWP4TC asks before it deletes, and there is a separate question for read-only files.

### Rename (`R`)

`R` renames the current file. To rename a group of files, enter `*` as the new name. NSWP4TC then asks for the old and the new pattern, for example `*.TXT` and `*.BAK`.

### Read-only (`O`)

`O` followed by `S` protects the tagged files, or the current file. `O` followed by `C` removes the protection. Protected files are marked `R/O` in the list and stay protected when they are copied.

### Print (`P`)

`P` prints a text file. Squeezed text files are unpacked while printing. Ctrl+X stops. `P` refuses the same file types as `V`.

### Switch drive or user area (`S`)

`S` changes to another drive (`1`), or to a drive and user area (`1/3`).

### Free space (`F`)

`F` shows the free space on any drive without leaving the current one.

### Verify (`Y`)

With verify on, every copy is read back and compared. `Y` switches it on and off. It is on when the program starts, and the main screen always shows the setting. Without verify, copying is faster but not checked.

### Drive without a disk

If there is no readable disk in a drive, NSWP4TC asks:

```
1: not ready! Y=retry/N=no/I=ignore
```

`Y` tries again after you have inserted a disk. `N` returns to the file list. `I` skips the check and leaves the access to the DOS.

## Key reference

| Key | Function |
|---|---|
| Cursor keys | move the bar, change the page |
| Space, `B` | next / previous file |
| `T`, `U` | tag / untag file |
| `+`, `-` | tag / untag all files |
| `M` | tag by pattern |
| `I` | invert tags |
| `A` | tag copied files again |
| `C` | copy |
| `D` | delete |
| `R` | rename |
| `O` | set or clear read-only |
| `V` | view text file |
| `H` | hex view |
| `P` | print |
| `Q` | squeeze or unsqueeze |
| `W` | filter the list |
| `S` | switch drive/user |
| `F` | free space on a drive |
| `Y` | verify on/off |
| `?` | help |
| `X` | exit to DOS |

`C`, `D`, `O` and `Q` work on the tagged files, or on the current file if none are tagged.

## Known limits

- Only drives 0 to 3 are supported.
- If a disk is removed in the middle of an operation, the DOS itself asks "Try again". Answering `N` there ends NSWP4TC.
- User areas follow the CP/M rules. They have not been checked thoroughly on XtalDOS.

## Changes from NSWP

NSWP4TC is based on the NSWP version of 26 May 1983. The main changes:

- full-screen list with a cursor bar, made for 40 columns
- drive numbers instead of drive letters
- list filter, tagging by pattern, tag all, invert tags
- hex viewer
- set and clear read-only; read-only files stay read-only when copied
- squeezing (the 1983 version could only unpack)
- copying a file under a new name
- a question before existing files are overwritten
- verify can be switched on and off and is on by default
- an empty drive no longer ends the program
- a full disk no longer leaves an incomplete file behind
- `C` copies and `D` deletes all tagged files, so the separate keys `M` and `E` are gone; `M` now tags by pattern
- `S` switches the drive (was `L`) and `F` shows the free space (was `S`)
- bug fixed: after using `Q`, copying a file to its own drive destroyed it

## Source code

The complete source is in [`NSWP4TC.ASM`](NSWP4TC.ASM). It is a single file in 8080 assembler with an origin of `100H`. You do not need it to use the program.

- The code is derived from a disassembly of the 1983 NSWP program. Labels such as `L0271` or `V1A80` show the address in the original.
- The comments are in English.
- The Einstein ROM (MOS) is called with `RST 8` followed by the function number, written as `DB 0CFH,158`.
- `NSWP4TC.COM` was built with a small assembler of our own. The source has not been tested with other assemblers such as ASM or M80, so small changes may be needed.

The conditions below apply to the source as well.

## How it was made

The Einstein version was developed with the help of an AI assistant, which wrote the code and the documentation. The ideas, the design decisions and the tests on a real Einstein and in an emulator are by jwich71.

## Copyright and licence

NSWP is copyright Dave Rand. This modified version is published with his kind permission (December 2026). Dave Rand did not make this version and is not responsible for it.

Changes for the Einstein: [jwich71](https://github.com/jwich71/), 2026.

NSWP4TC is free of charge and **may not be sold**. Please pass it on only together with `README.ASC`.

The program is provided as is, without any warranty. Use it at your own risk and keep backups of your disks.

## Thanks

To Dave Rand for NSWP, and for allowing this version.
