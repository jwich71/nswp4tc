NSWP4TC v0.97
File manager for the Tatung Einstein
=======================================

NSWP4TC is a full-screen file manager
for the Tatung Einstein TC01 running
XtalDOS, made for 40 columns.

It is an UNOFFICIAL, MODIFIED VERSION
of NSWP by Dave Rand, Edmonton,
Alberta (05/26/1983).
Dave Rand did not make this version
and is not responsible for it.


COPYRIGHT
---------------------------------------
NSWP is copyright Dave Rand.
This version is published with the kind
permission of Dave Rand (e-mail,
December 2026).
Changes for the Einstein:
jwich71, 2026.

Free of charge. This program MAY NOT
BE SOLD. Please pass it on only
together with this file.

Provided as is, without any warranty.
Use it at your own risk and keep
backups of your disks.


REQUIREMENTS
---------------------------------------
Tatung Einstein TC01 or an emulator
with XtalDOS, 40 column screen.
NSWP4TC calls the Einstein ROM (MOS)
directly, so it does not run properly
on other CP/M computers.
Tested on a real Einstein and in an
emulator.


START
---------------------------------------
NSWP4TC         show all files
NSWP4TC *.XBS   show only these files


KEYS
---------------------------------------
Cursor keys  move / change page
Space, B     next / previous file
T, U         tag / untag file
+, -         tag / untag all files
M            tag by pattern, e.g. *.TXT
I            invert tags
A            retag copied files
C            copy tagged files, or the
             current file if none are
             tagged
D            delete tagged files, or
             the current file if none
             are tagged
R            rename file(s)
O            set or clear read-only for
             tagged files, or the
             current file
V            view text file
H            hex view
P            print file
Q            squeeze or unsqueeze
             tagged files, or the
             current file
W            filter list, e.g. *.XBS
             (Enter = all files)
S            switch drive/user
F            free space on drive
Y            verify on/off
?            help
X            exit to DOS

Marks in the list:
  *  tagged     #  already copied
  R/O  read-only file


COPYING
---------------------------------------
Drives are numbers, as usual on the
Einstein. Type the destination as
drv</usr><:fname>, or type ? for a help
page with all variants:

1      drive 1
1/3    drive 1, user area 3

A single file can get a new name:

1:NEW.TXT    drive 1, name NEW.TXT
1/3:NEW.TXT  drive 1, user area 3,
             name NEW.TXT
NEW.TXT      same drive, new name
1:*.BAK      drive 1, new file type

With verify ON every copy is read back
and compared. Y switches verify on and
off. It is ON at the start, and the
main screen always shows the setting.
OFF is faster, but not checked.

If there is no readable disk in a
drive, NSWP4TC asks:
Y=retry  N=no, back to the list
I=ignore, leave it to the DOS

If a file already exists, NSWP4TC asks:
Y=overwrite  N=skip  A=all  X=stop


SQUEEZING
---------------------------------------
Q, then S packs files to save disk
space. The second letter of the file
type becomes Q: LETTER.TXT is packed
to LETTER.TQT. The original file is
kept. With verify ON every packed
file is unpacked again as a test.

Q, then U unpacks. V and P can show
and print packed text files directly.

The format is the classic CP/M "SQ"
format. Large files take a while, and
files that would not get smaller are
skipped.


CHANGES FROM NSWP
---------------------------------------
- full-screen list with cursor bar
- 40 column screen
- drive numbers instead of letters
- list filter, tag all, invert tags
- hex view
- set and clear read-only
- squeezing (original: unpack only)
- asks before overwriting files
- V and P refuse .COM .PIC .XBS .BBC
- V ignores control characters
- C copies and D deletes all tagged
  files (M and E are gone)
- every copy is verified, can be
  switched off with Y
- an empty drive no longer ends the
  program
- read-only files stay read-only
- a full disk leaves no broken file
- tag files by pattern
- copy a file under a new name
- help page for the copy destination
- S switches the drive (was L),
  F shows free space (was S)
- bug fixed: after Q, copying a file
  to its own drive destroyed it


KNOWN LIMITS
---------------------------------------
- Drives 0 to 3 only.
- If a disk is removed in the middle of
  an operation, the DOS asks "Try
  again". N then ends NSWP4TC.
- User areas follow CP/M rules. They
  have not been checked on XtalDOS.


HOW IT WAS MADE
---------------------------------------
The Einstein version was developed with
the help of an AI assistant, which
wrote the code and the documentation.
The ideas, the design decisions and the
tests on a real Einstein and in an
emulator are by jwich71.


THANKS
---------------------------------------
To Dave Rand for NSWP.

Contact:
https://github.com/jwich71/
