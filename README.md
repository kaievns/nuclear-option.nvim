# Nuclear option for NeoVim

I seem to like vim, or more specifically the modal editing within terminal
aesthetics with flashing fast UI. At the same time I'm rather allergic to its
default key bindings. And so this is my attempt to re-imagine the defaults with
more ergonomics in mind.

## Why?

1. The default setup in vim is mnemonic, it makes it easy to memorise but
   doesn't necessarily makes it ergonomic to use. Objectively speaking I have
   nothing good to say about choosing h/j/k/l and ^/$ for navigation
2. One _"doesn't simply remap a few keys"_ to make Vim work differently; it
   breaks things. So a full-reset seems justified
3. Some of us poor sods don't actually use QWERTY or even that physical keyboard
   layout designed in 1870 so that typewriter bits and bobs wouldn't jam

## How?

1. confine everything to two 3x5 keyboard halves, it will translate to very wide
   variety of physical keyboard layouts and utilise the most comfortable finger
   positions. i'm assuming ortho-linear 30% here, but logic will extrapolate to
   back to standard QWERTY/PC keyboards
2. use consistent _logical_ organisation of keys. left side is for actions,
   right side if for navigation. utilise strong finger positions for more
   commonly used key bindings
3. layout agnostic, auto-remap to a target layout to keep keys in the same
   places. think muscle memory over mnemonics. harder to remember but just as
   useful once you learn them. and it's inclusive for other layouts
4. lean on "normal" Ctrl-ZXCV and Ctrl-SAO keys for common operations.

## What?

Normal mode (lower/CAPS) for most common text/code navigation and editing

```
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
|       | Change|       | Repl  |       |   |       | Home  |  Up   | End   | PgUp  |
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
| Undo  | Cut   | Copy  | Paste | GoTo  |   | Help  | Left  | Down  | Right | PgDwn |
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
| Flash |       |       | Selct |       |   |       | Ins ^ |  Ins  | Ins $ | Find /|
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
                         | Tab: Indent  |   | Ent: Line bel|
                         *--------------*   *--------------*

*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
|       |       |       |       |       |   |       | Sel-H | Sel-Up| Sel-E | Sel-PU|
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
| Redo  |       |       |       |       |   |       | Sel-L | Sel-Dn| Sel-R | Sel-PD|
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
| Flsh-B|       |       |       |       |   |       |       |       |       | Find ?|
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
                         | Tab: Unindent|   | Ent: Line bel|
                         *--------------*   *--------------*
```

Alt mod (lower/CAPS) for navigating/editing larger chunks of code or text

```
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
|       |       |       |       |       |   |       |       | Blk-Up|       |       |
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
|       |       |       |       |       |   |       | Prv-wS| Blk-Dn| Nxt-wS| Nxt-wE|
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
|       |       |       |       |       |   |       |       |       |       |       |
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
                         | Tab: <Tab>   |   | Ent: <CR>    |
                         *--------------*   *--------------*

*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
|       |       |       |       |       |   |       |       | Sel-BU|       |       |
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
|       |       |       |       |       |   |       | Sel-wS| Sel-BD| Sel-wS| Sel-wE|
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
|       |       |       |       |       |   |       |       |       |       |       |
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
                         | Tab: <Tab>   |   | Ent: <CR>    |
                         *--------------*   *--------------*
```

Ctrl mod (lower/CAPS) is for standard ctrl-* as well as the editor level
commands, controlling panes, etc

```
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
|       |       |       |       |       |   |       | Buf-L | Pan-U | Buf-R | Nxt-Bf|
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
| Sel-A | Save  |       |       |       |   |       | Pan-L | Pan-D | Pan-R | Prv-Bf|
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
| Undo  | Cut   | Copy  | Paste |       |   |       |       |       |       |Tgl-Com|
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
                         | Tab: <Tab>   |   | Ent: Line abv|
                         *--------------*   *--------------*

*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
|       |       |       |       |       |   |       |       |       |       |       |
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
|       |       |       |       |       |   |       |       |       |       |       |
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
| Redo  |       |       |       |       |   |       |       |       |       |       |
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
                         | Tab: <Tab>   |   | Ent: Line abv|
                         *--------------*   *--------------*
```

## Copyright and license

All code in thi repository is released under the terms of the MIT license

Copyright (C) 2025 Kai Evans
