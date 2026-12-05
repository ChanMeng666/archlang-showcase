# One tweet = one house

**A complete dwelling whose entire source is 280 bytes, and it passes the strict check. The tweet
*is* the program. Paste it into the playground and you get the same drawing `archlang compile`
makes.**

```arch
plan"Home"{room id=a at(0,0)size 4mx4m label"Living"
room id=b at(4m,0)size 2mx4m label"Bed"
walls from rooms exterior 200 partition 100{open between a and b}door on a.top at center width 1m
window on a.left width 1m
window on b.right width 1m
furniture bed in b anchor top flush}
```

**[Open it in the playground](https://playground.archlang.uk/#z=bc2xasNAEIThXk8xqEogmLNRmyZVirzEnm9lLdztitUqMjF-9yCCwUXq_xtmrqT9pzXub27WIOWdQPGS3tLrIj-MoV2HhkqZa_8l36KXvnvIvMuhPejpiX5w6buNal0wujXskwV8DXYxxyklzOQhIaY4pnSzmRWZY2NWEEgL8r2YOUxBh7AZFDizBjs2KTHh2LpNtNj2RyqP8V_JB5fL9JTG1VVidUbmAlFkkJ4nc-wvY12X6f4L)**

![A 280-byte floor plan: a 4 x 4 m living room open to a 2 x 4 m bed alcove, with a front door,
a window at each end and a bed](plan.png)

## The counts

| File | Bytes | Verdict under `@chanmeng666/archlang` 1.71.0 |
| --- | --- | --- |
| `plan.arch` | **280** | `validate --strict` clean: no errors, no warnings |
| `plan-strict.arch` | **145** | `validate --strict` clean: the smallest strict-clean plan here (see below) |

Both numbers are `wc -c` on disk. `plan.arch` ends with `}` and **no trailing newline**, which is
what makes it exactly 280 rather than 281. Copying it out of the fence above may add one back; the
compiled SVG is byte-identical either way, so only the counter cares.

## Rooms first, walls derived

The house is written the way ArchLang now asks a plan to be written: the rooms first, and every
wall derived from them.

- `walls from rooms exterior 200 partition 100` draws the shell round both rooms and a partition
  on the edge they share.
- `{open between a and b}` takes that partition away again, so the bed alcove opens off the living
  room. One clause instead of a second door.
- Every opening is placed on a room's edge (`on a.top at center`, `on a.left`, `on b.right`), so
  none of them names a coordinate and none of them can drift off its wall.
- `furniture bed in b anchor top flush` puts the bed against the alcove's north wall, headboard to
  the wall, from the catalogue's footprint.

Everything else is the language's defaults doing their job. `units`, `grid`, `north`, `dims`,
`title`, `uses` and every `id=` that nothing references are left out. Whitespace is only needed
between two tokens that would otherwise merge, so `…b}door on…` needs no separator.

## What the compiler says it is

Nothing below is written in the source. It is derived, and it is how you know 280 bytes bought a
building rather than a picture of one.

`describe --json` returns this caption ([describe.json](describe.json)):

```
"Home" — a 2-room floor plan, 24 m² total: Living (16 m²), Bed (8 m²); 1 door, 2 windows, entrance via door_1.
```

| Fact | Where it comes from |
| --- | --- |
| `Bed` is a **bedroom** | Nobody wrote `uses`. The label is classified by the vocabulary matcher, which is also why the plan owes that room a window. |
| `Living` is a **living room** | The same matcher. A living room is owed daylight too, which is why there is a window on each end. |
| The front door is the **entrance** | Derived from the wall it stands in being exterior, not declared. |
| The bed alcove is reachable | The cased opening `open between` leaves in the partition joins the two rooms on the access graph. |

## The warning-free floor: 145 bytes

`plan-strict.arch` is the smallest plan here that `validate --strict` passes while still being a
place: a 9 m² cabin with a door to get in and a window to look out of.

```arch
plan""{wall id=w exterior thickness 200{(0,0)(3m,0)(3m,3m)(0,3m)close}room at(0,0)size 3mx3m door on w at 1m width 1m window on w at 4m width 1m}
```

**[Open it in the playground](https://playground.archlang.uk/#z=RYrBCsIwEAV_5dFTCh7WxqsfE5pAF7NZSRZSLP33ohW9DAMzzxzKMGw95AyO9460WqqsFbbw_CipNUxEm6MLjc7Ll15GR2_OWVvaq6og2Gdq_ErwsnpBVK3Qgo5guAo6R1tOKVH7L93-aT8A)**

![A 145-byte floor plan: a single 9 m² room with one door and one window](plan-strict.png)

Every clause in it is load-bearing. Delete the door and you get two warnings at once
(`W_ROOM_DISCONNECTED`, the room cannot be entered, and `W_NO_ENTRANCE`, there is no way into the
building). Shrink the room past 4 m² and `W_ROOM_TOO_SMALL` fires. The room, the door and the
window are the whole plan.

## Code golf: the smallest livable plan

**Beat 145.** Reply with your byte count.

Rules, so the number means something:

1. `npx @chanmeng666/archlang@1.71.0 validate <file> --strict --json` must report `"ok": true` with
   an empty `diagnostics` array. Zero errors *and* zero warnings.
2. `npx @chanmeng666/archlang@1.71.0 describe <file> --json` must report at least **one room, one
   door and one window**, and `access.hasEntrance` must be `true`.
3. One file, no `import`. Byte count is `wc -c` on that file.
4. No zero-width or invisible characters. If it changes what the plan *means*, it does not count.

Rule 2's `hasEntrance` clause is there because a wall category the linter does not know (`ext`
instead of `exterior`, five bytes shorter) leaves the building with no way in. The strict check
catches that today; the rule says what is meant rather than relying on a linter to agree.

## Reproduce

```bash
# from the repo root
wc -c plans/tweet-house/plan.arch plans/tweet-house/plan-strict.arch

npx -y @chanmeng666/archlang validate plans/tweet-house/plan.arch        --strict --json
npx -y @chanmeng666/archlang validate plans/tweet-house/plan-strict.arch --strict --json
npx -y @chanmeng666/archlang describe plans/tweet-house/plan.arch --json

npm run render tweet-house      # plan.svg + plan.png
npm run links                   # the playground links above
```

`plan-strict.svg` and `plan-strict.png` are rendered the way `scripts/render.mjs` renders
`plan.arch` (`compile()` plus `scripts/raster.mjs`'s `svgToPng`), pointed at the second file.
