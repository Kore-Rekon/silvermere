# MajorMUD Plus on MBBS v10 — captures

Byte-level captures of the stock add-on on an **MBBS v10 R34** board, used as
the behavioural oracle for silvermere's MajorMUD Plus support. They are kept
apart from the twelve T-005 captures beside them: those replay the stock game
under MBBSEmu, while these come from the real NT host (MajorMUD 1.11p-WG3NT,
Plus 1.0e-WG3NT, `Feb 17 2005 11:12:51`), where the add-on receives input
normally.

| Scenario | What it shows |
|---|---|
| [`plus-menu`](plus-menu/README.md) | the `[*]` line, `*` and `*junk`, the Information screen, `Invalid Entry!` and the non-sysop `A` repaint |
| [`plus-describe`](plus-describe/README.md) | the description menu with no text, the About screen, the full-screen editor (Ctrl-G save, Ctrl-O abort and confirm) |
| [`plus-describe-line-mode`](plus-describe-line-mode/README.md) | the same description menu with ANSI off: the host's `EDITOR OPTIONS:` menu and its save |
| [`plus-life`](plus-life/README.md) | the life price prompt, a decline, and the nine-life cap |
| [`plus-registry`](plus-registry/README.md) | the registry menu, editor and card: all ten labels, all ten lines, Age 42, save, and the card by first name |
| [`plus-registry-lookup`](plus-registry-lookup/README.md) | `L sysop` (account user-id) gives `User not found!`, `L Test` prints the card, and an empty search starts at `a` |
| [`plus-registry-search-empty`](plus-registry-search-empty/README.md) | a registry search at `Z` answers `No registry entries found!` twice |
| [`sysop-plus-tools`](sysop-plus-tools/README.md) | the sysop menu: `V` with and without a record, `A` with and without a name, and the empty listing |

Every directory holds `raw.bin` (the server's bytes, CP437 + ANSI, telnet
negotiation removed), `plain.txt` (`raw_to_lines(raw.bin)` with `>>> 'cmd'`
markers), `script.json` (the sends and their offsets) and `README.md`.

The BBS login and TOP menu were stripped: each capture starts at the MajorMUD
banner after `/GO MUD`, and the first send is the scenario's first key. The
add-on's `WCCMMPLS.MSG` is not in this tree; `silvermere import --plus PATH`
installs a licensed copy.

The source board was configured for free, instant use (`DESCCHRG 0`,
`DESCCOPP 0`, `BUYLIFE 0`, `COPPLIFE 0`, `DESCLEN 10`, `NEEDAPPR NO`), which is
not the package default. The description charge, a saved-but-unapproved
description, a paced approval listing and a successful life purchase were
therefore not recorded.
