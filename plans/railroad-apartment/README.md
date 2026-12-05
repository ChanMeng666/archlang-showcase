# Railroad Flat, Unit 3R

**A walk-up apartment 3.7 m wide and 18.3 m deep, between two party walls. The street and the
rear are the two faces that can hold glass, so an airshaft lights the middle rooms.**

![Railroad flat, unit 3R](plan.png)

An original drawing of a familiar type, not a real listing, address or building. The railroad flat
is the New York tenement apartment whose rooms run one behind the other, like the cars of a train,
from the street to the back of the lot.

## The problem the shape sets

The unit is 3.7 x 18.3 m over its outer faces, 3.1 m wide inside. Both long walls are party walls
shared with the buildings next door, so you cannot cut a window into either one. Draw the rooms in
a row behind the street wall and the linter says what anyone who has lived in one knows: a bedroom
with no window, a living space with no daylight, a bath you reach through a bedroom.

## The answers

| What `lint` asks for | What the plan does |
| --- | --- |
| Daylight for the middle of the flat | An airshaft cut into the east side, 1.25 m wide to the lot line and 2.1 m long. The kitchen, the study and the hall each get a window onto it. |
| A way in | The door from the stair hall comes through the east party wall into the kitchen, in the middle of the flat, where the stair of a narrow walk-up lands. |
| No bath through a bedroom | The bath, the laundry and the bedroom open off a hall. The rooms still run one behind the other, but no route crosses a bedroom. |
| A clear walk to every room | The study is the passage between the kitchen and the hall, so its desk and shelf stand against the west wall and the path keeps 700 mm and more. |

The rooms are written first and every wall comes from them:

```arch
walls from rooms exterior 300 partition 100 {
  open between r_living and r_kitchen
}
```

No room covers the airshaft, so the shell that `walls from rooms` derives steps in round it on
its own: three exterior walls, each 300 mm, with the windows on them.

## What the compiler says

Under `@chanmeng666/archlang` 1.71.0, `validate --strict` and `lint` are both clean
([lint.txt](lint.txt), [lint.json](lint.json)); the coverage line notes only that the plan
declares no site, so orientation is not checked. From `describe` ([describe.json](describe.json)):

| Room | Area to wall centrelines | Net |
| --- | --- | --- |
| Living | 16.32 m² | 14.26 m² |
| Kitchen | 9.52 m² | 8.23 m² |
| Study | 4.80 m² | 3.91 m² |
| Hall | 8.04 m² | 6.57 m² |
| Bath | 4.84 m² | 4.20 m² |
| Laundry | 2.42 m² | 2.00 m² |
| Bedroom | 11.90 m² | 10.23 m² |
| **Total** | **57.84 m²** | **49.40 m²** |

The airshaft is an `outdoor` surface, 2.94 m² as drawn, and is not in the
total. One thing the drawing shows by hand: the room chains come from `dims auto rooms`, and the
overall 3.7 x 18.3 m from two `dim faces` lines. `dims auto all` would also want the two windows on
the airshaft dimensioned, and a dimension inside a light well reads as inside the building, so
the plan uses the room chains instead.

## Reproduce

```bash
npm install
npm run render railroad-apartment      # plan.svg + plan.png
npm run overlay railroad-apartment     # plan-annotated.svg + .png
npx -y @chanmeng666/archlang validate plans/railroad-apartment/plan.arch --strict --json
npx -y @chanmeng666/archlang lint     plans/railroad-apartment/plan.arch > plans/railroad-apartment/lint.txt
npx -y @chanmeng666/archlang lint     plans/railroad-apartment/plan.arch --json > plans/railroad-apartment/lint.json
npx -y @chanmeng666/archlang describe plans/railroad-apartment/plan.arch --json > plans/railroad-apartment/describe.json
```

## Open it in the playground

[Edit this plan live](https://playground.archlang.uk/#z=rVhLbyO5Eb7rVxTsw3qAHqElW2OPgwngRRIEyCKHyeaQk8FuVqsZU6RAVlvSBvvfgyqyXx7Jm2DHFzdbxY_1-OrBvoZ_OkNw-_URFARlbPBKQ2MVgXGg4KDsy8duv1xcL67hyYEPZmucsqCDOhi3Bd-AgkbtjDUqAJ32WIDzxGioLFgTScQCKK0DxriEn1t8e1RcXAO1CH_HA_zLhxcgdLhDR6D2KpA8HVofEYL3uwihc-AdQoWtcVq2emoxFGDNC8q6ViGKdgwdlHEFNMHv5LdIAZGAvKwqVb-wJD9bT8lWVrJj15gIt8t7OMLqYXkLO_CvGMBQBN8RBmhUjXEJP3pqwXq3ZY_ZCCogsOanvI6tCqjhYKjNpladsdq4bQSHRwLtfSggevDOnqZK3jgfqP0AKtsZUAW4ib7jl7Vy0HqrYWtVjEuOEeytcr0bFIFF9YpRtu6M1hZ7U8XzWoWXYsC2xrFNUZ0iRM-UqFCzx3vFnYeDcdofClBgzSuHNu5VjSLAP2t1smbbEgtUilrWt26R8YPvtu2I2fvZRLDq5DsC5eIBQwTekbTkiAty9Duklo9TIzeYYfYErdJL5qYyIbaqkZDVHS2uwbgcYlSRIBqN4mJ-82KobtEVstDGMbRY2vuiVdYmTbbIdE52C3sX1xKuKZ-UCWmH36OL48HDMcZdCEHOB6F1JGPt4vodelcd5awc2Ustp5c852g5ZJLWwceIcepx4cbV1z75_mIVFX0FuIL_LEA4H2G3WwBsg9GwKRcAe7XHAE9r2PvAuUQLgFgri7B6FAHhKHT7BUCLHH5Yfy5LkWpRdzYbuACwuEWnFwsAVdc_G7I40acRfbqsT5L5E8Y6wNWTZGF1ymmIFLAvTpMaUSEdEB3QwU_Tb-rjS759rzo89lxniGIMaqROn5jpEnoh6hAS5pECqzqnw2lMsT5EioZsnpO37ugMb2Fr-iyeMVc0mHOWWjQh0zVb_n-ydXnF8bmGj7__b4j7NXxlsyt_xBQD8hIbqNFRQGscZmWnacxKOU91y_46wrosy-Xy9q4sC4E8wf0nfrMqy7J85PIjvq25RkcwNGS7xmBeUUNs0VqIhHu2GoLvnAZDywWknUZ_Cc851nzkTVmUH4D_ovkFgU8-3j2UJVhVoYWrn0T0CqDjROs3Npb9TWZXYZghZ_9mZAb6MEVeT5D_lkSvEnK_sUe2OMNNLOg1Zp_0uOyx4_puxP0Hi15B1tg3janxHY2FJXtvT1vvGFs8_QFuJAbzxd1GFuv1N4vVWhbDU1blr8rabJ8cU5tQd1aR8e6yQpJbg6kZMJm6ZlPXo6k_KmrZ0nREv_GCC3Oi9rhs0hR3tZoEPYlm1Tsy1tDpEm6FGib6Jr-MIb_dTPRNpSHj9oVi5glh_Z9fMaTCNua0pNljemQO3kyqX9FXNC4TMj7k1zTJth9SklIbENPvH1jn27IsciljRCPB8Q5QdMhTDeotsvCqLDmT0sQjqqWSi0fCYHxgtAkMu5RbDkgZGmr3kICibp8zC4Bfk_nTGlGAitCowP_y-MZDDP4hVQ5uRZXvwg_CsIbbrmEBce_JO83q-o6kPm6DekXLURsqEAdtvdqUxf39pg_bSjJ1QoenLP0diybrEwdjL1XvYpiphlYxRr34tqovIEEZ_UU_c9U9cSQHDy-DNG6OI8dJDoykAsHBaGrhc1lClJnfuIMKepHiJi_0F5-L0BjFodhJGHOjIuCMPQv-Fk9qwgRvbHW5LP0G2Ghrn_ojVtovUKlZT41O75YWmx6Q6zIPnwjysvcC-Sw7O62vJNEanu_PnzopN5vNcG5-uyS_H0-em5LLyXlTUM8Apz55mEQv6Y36OxG2nzU49eWJVT0Yl_P4eQW1imli92N6i5GK4OGctlxuL8Gt34Vbn7X-LF5P0HkWVJ4ozWfr-3Pkut98i9T334Qkq5xN-fj1meMTv_tNvBpsOHvwwxmMng5vXFKhntixOgu3-lSW34UA0HTBGeoCN77hGaJvFKvZPMuT2irjIo3xkkzyTRORYMVdcJxXmBJmDO0MtvZNg_hMqrLSc25WXJ9X5dBWN5vyyMuLCPT6LDcMbspvlUpBm2p1CSVdGWd6lGVxe1vO-sTnNwhvTOnkug1zVXoiTh10t8n-uS_L46cedGyNI2h-9xyNe_kNUCmeF4Ei-VcE-F-0W31-D6gJhueDS0Azl9-9BZr7HONLopQ8jVgp476xLcVhPXWZSM6j0HI_5Qg-lGXxsLnf5ADebcoj-71RNZfNfOgFlMr7F75cNO9qJWNDYinPfnOl5niKWuqqCdrYk3oTV_3-3IKmu6NxM2_L7jm7L28_1G-DJdtzRen33872zwFU5Bv1JL1yYxP9U0KkN28C7LvKYupj49moLziRE_S4HnKdO9oUzbG5kWR6vYi2Kje_Z_vt6tJ2HpGCr3DuR9RS5KcxSKaUU5YOvVnuzBr31Ebp8VK64zgMMnldTNMuX3q5pTBeMfk6yTftcVXwN5RWpdFXm10E1ZEfruna7NInTbmtPHBZ_fjHfMGT1aD6XZpMpvIie1ZwAUDyrSfN-_vg_401XfwSJUL8hdk9Vye4egp1-5Ny2yu5BPy6-C8)

The link carries the whole source in its fragment. Change a room's size and `walls from
rooms` derives every wall again.
