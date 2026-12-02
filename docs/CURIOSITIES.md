# Curiosities

## The bugs

- **A typo**: after stage 1 the woman says **ロゼッダ** (with ゛ over the タ) instead of ロゼッタ, as every other time
  (p02:9306, second line: the ゛ row has an A7h above that letter).
- **Tables read from the BIOS**: the waiting time of each room comes from p00:5B7A, which only has the words of
  stages 1-7. In internal stages 8-10 (the two bonus games and the cell) the next word is read, 0020h, and the time
  comes from the BIOS bytes from 0020h on (p00:5B66). The same with the enemies of p01:7A20 and the treasures of
  p01:7ECF; in those stages the enemy turn does not run, and nothing happens.
- **The treasures of stage 7**: its room table (p02:8061) has 17 words, rooms 0 to 16. In rooms 17, 18 and 19,
  p01:6A5A reads what follows, which is the list at 8083h, as if they were pointers: 3701h, 1FB8h and 0212h.
- **One frame too many**: at the start of the game, p00:42D4 loads Lupin with C055 as the scenes left it (4), and
  p01:6D8F counts four frames from the list of direction 0 and runs into the next one: Lupin's first frame belongs
  to another list until he moves (checked in the running game).
- **A byte nobody reads**: each sprite type has two bytes in the collision table at p01:6FDA, but p01:6F75
  overwrites the second (`ld d,e`) before using it.
- **Three `nop`s** in the middle of Lupin's step (p00:46FC): what was left of something removed.

## Leftovers of an older version

At the end of several banks there are things nobody points to (no table word, no code operand):

- **Bank 5**: the end of a room map and an almost complete one (BED0h-BFCAh, 612 of the 672 bytes), with the same
  RLE: rooms that are in no stage.
- **Bank 7**: an old copy of the gum code of bank 0 (what is from p00:5F0B on), with other addresses: from when
  that code was somewhere else.
- **Bank 8**: more than 4 KB of 8×8 tiles that no stage uses (about 140, with letters at the end).
- **Banks 9 and 15**: sprite colours (groups of 16 bytes) that no word of the colour table points to.

And inside the code, routines nobody calls: a division (p00:4164), BC × 6 (p00:4839), a fade to black of the
palette in 7 steps (p01:723F), a copy of the sprites (p01:6838), a test of the two VDP pages (p02:89FA) and the
pieces in [Secrets](SECRETS.html).

## More

- All the music engine's RAM is at F100-F21F, **right above the stack** (INIT puts it at F100, p00:4011).
- The text window **rises line by line**: each step clears 16 lines and paints the block again two rows further
  down in the text (p02:85C7, p02:8689).
- Lupin runs: after 17 frames walking, the step is doubled (p00:46F5).
