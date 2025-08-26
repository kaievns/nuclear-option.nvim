# Nuclear option

I seem to like vim a lot, i'm just allergic to its default key bindings. And so
this if my attempt to re-imagine the defaults with more ergonomics in mind.

## Why?

1. The default setup in vim is mnemonic, that doesn't make it ergonomic
2. I have nothing good to say about choosing h/j/k/l and ^/$ for navigation
3. Some of us poor sods don't actually use the QWERTY layout
4. Some of us don't use keyboards designed for typewriters in 1870

## How?

1. confine everything to two 3x5 keyboard halves
2. use consistent _logical_ organisation of keys
3. layout agnostic, keep keys in the same places
4. lean on "normal" ZXCV and SAO keys for common operations

```
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
|       |       |       |       |       |   |       | Home  |  Up   | End   | PgUp  |
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
|       |       |       |       |       |   |       | Left  | Down  | Right | PgDwn |
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
| Undo  | Cut   | Copy  | Paste |       |   |       | Ins ^ |  Ins  | Ins $ |       |
*-------*-------*-------*-------*-------*   *-------*-------*-------*-------*-------*
```

## Copyright and license

All code in thi repository is released under the terms of the MIT license

Copyright (C) 2025 Kai Evans
