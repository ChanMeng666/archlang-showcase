# Tea Pavilion

**A garden tea pavilion on a walled town lot. An original design: a 4 x 4 m tea room and the three
small rooms that serve it, and a garden planned round the guests' approach and the view of the
pond from the floor.**

![Tea Pavilion](plan.png)

## The brief

> A pavilion for tea in a town garden, 20 x 14 m, the street to the north. One tea room for a host
> and a few guests, a preparation room for the host, a vestibule where shoes come off, and a WC.
> Guests wait in the garden before they are called in. The tea room looks onto water.

It is not a real pavilion, and it does not follow one.

## Design decisions

- **The approach.** Guests come in at the gate from the street, wait on a bench inside it,
  and cross the moss on stepping stones to the vestibule on the north side. The way in turns twice.
- **A low window.** The tea room's south window is 2.4 m wide with its sill at 300 mm, the height
  of someone kneeling on the floor; it frames the pond.
- **The veranda.** The tea room opens east onto a deck that wraps its east and south sides, through
  a 3 m sliding glazed door. One roof polygon covers the rooms and the veranda.
- **The host's side.** The preparation room (a stove, a counter, a sink) has a sliding door into
  the tea room and a door out to a small paved yard, so the host never crosses the guests' way.
  The doors between the rooms slide, so none swings into a small room.

## What the source shows

The tea room is square, and the plan says so with one constant:

```arch
let TEA = 4000              # the tea room is square
room id=r_tea  at (TX, Y0)         size TEA x TEA label "Tea room"         uses living floor timber
```

The low window is one line:

```arch
window fixed on r_tea.bottom width 2400 sill 300
```

The roof is one polygon over the rooms and the veranda, drawn from the same constants:

```arch
roof polygon (X0 - 750, Y0 - 750) (TX + TEA + 1950, Y0 - 750) (TX + TEA + 1950, Y0 + TEA + 1950) (X0 - 750, Y0 + TEA + 1950)
```

The garden is six kinds of ground: a deck, water, raked gravel, moss (a `lawn`), paving and
planting beds.

## By the numbers

Under `@chanmeng666/archlang` 1.71.0 (`describe --json`, [describe.json](describe.json)): 4 rooms,
30 m² to wall centrelines and 25.76 m² net; the tea room is 16 m² (14.06 m² net). 6 doors and 5
windows. On a 280 m² lot, 151.71 m² of veranda, pond, gravel, moss, paving and planting. The main
entrance is `d_entry`, the vestibule door, on the street side. An A2 landscape sheet at 1:50, with
the room schedule and a legend.

`validate --strict` and `lint` are both clean ([lint.txt](lint.txt), [lint.json](lint.json)), and
lint reports no family it skipped.

The 3D preview beside the plan comes from the same file.

## Reproduce it

```bash
npm install
npm run render tea-pavilion      # plan.svg + plan.png
npm run overlay tea-pavilion     # plan-annotated.svg + .png
npx -y @chanmeng666/archlang validate plans/tea-pavilion/plan.arch --strict --json
npx -y @chanmeng666/archlang lint     plans/tea-pavilion/plan.arch --json > plans/tea-pavilion/lint.json
npx -y @chanmeng666/archlang describe plans/tea-pavilion/plan.arch --json > plans/tea-pavilion/describe.json
```

## Open it in the playground

[Edit this plan live](https://playground.archlang.uk/#z=pVhdb9s6En33rxgkD01R16D8lTgXWaC4KPZlFyjuBpsURWHQ0tjiRia1JGU5d9H_vpghJUtykha4fUhNinNm5sxwOOQl3KOEL_KgCmX0LUjYSZuhhjJOwdZY8CjHYDRIqGVRYAbe1BoK4yejy9ElfNJgrNopLQvI0KmdHoM2HiRYlEULNYH7HGFTqSJTegfKgdvLoiDgsrKlcXgLRiPM4Qhz2JPW0SVYY_ZjkDqDDeZKZ6A8-Bx53oHPpQeH9oCg_BgklBZLaaUn06MoHNB5takKZBgJD79P4IEEfY6jy2gyuBJ15kB5B66UKZJdyrEuWZbWyDRneZo4KKyD73-v0HkHqdkjKA0BFHbSI2yt2fPIeYvox1BL5QmV5jao0xyUdiqLpusMUmuci1bt6afR4DyWJfHlvNHowJtgQePTGOocLYLLDUY7zHYbuPYomQQwJWoHKB3p9waI2ANaqTMJlc7QMmaGWALKA7pxZKowNdRKZ6Ym55gaU_mc0wC2Vu4xEFQanY3BoYeW1RzVLvdgtuDMHimuTxqxUHoXbMuN81Ab--RORA2DF0M-hlr5nNVT3mXG2NElKB2paL2UnB2nRWAq3_AV0noyKgup4aKb9BfwvxFApUlyvx8B7KzKYCFGAKUs0cKnKRRSZy6VJY4AXCoLhOSWV2hjfQ5VyfM5ZpRknJkjgAJ3qLMRfVIeWQvEXAhyPJHjXrmSQ3ia3JhKZ9I-w5UYg3gPV1MhRP9nMheChu3PEcAPUnYJH__ivxCLSA8j_sHBMEd0YCtNnHIGpKi9pZiiu4WZELDfE-do-bMbQxLmSmm9oqi6CfPi4VEA3MFiIQT0_l2y7hqdhy3vwW3YQWgPKu1S6-H-kSBW4hwibIheajgvrW8kv7JyIq2B-vwpTrxkTQtCFeu_lbQYxT4_3sMd-U20hxXZnV3XKQDtg6tHMYav4n0L59SfCMlCiCPFEAq5wQIuHn6_6GuFyqGDOoVtQUnsVYE9fNS-wYcPjBfVMD5B9_D_3VSKix4-he45quDS0tNBO7HjA3xg3EbHbOjDl8HGvQg6npRPc9SvOULEspL7xxeIoqAc-W9Uch_jcNEnqlAHKo-Njv0GLcWDMzCUlnBU4NGjVcZy2NqMpBQNu4aKEhe_cApZY7ZgDrE0Boi2_IfSOYZlk98u1P2gNJacUBukzhiec5oAqCi1AhmmT-8cYLbDRoyrNC3kUjsJjG2hNMXzzmiO-ke4XoS48K_3xCB8YK4-QLL6hW_difcDzN63U0XhkupuQzXlU-8d1PKZDoa2gLPLY_5J9f3doLaH2BPYCEKFVtldtg6pSKlDPyfecOpRcaFKojKf0zYHV3PboGtps548bzhwheK-YoO-RoxgTCRvSekp1CJmxLpOWU9Av-FKcALkxHwTkFYQ4uyE6FG-AcnH3QuQYaP1MDtW0tc3QKksQiCOV26M93QOeuari1Hg1p9AIpWm8mdcUkIC7Ar5J2brxlzWQP5ZPtOHwZmJZg9xnoSGwTVxjv3DVh0xOyFFUwPAdE42qaLgYtqKpNLhnjhvpWJqTFd92jveJdMugleF50rBCL2YLxqVVEBf0znkbtUKJT8ROoViOns9Fn28E4XbymrlK4u3ZyeQLPaUSrgv_fNv3KN6F0sNn8kSXGpNUUAu9c6B3JgDxk7Oy02B3NBLKpc12iZGrT5IjXamwHVYK3dSaec77Jvtlto8TtJwns2FOFL8VAxSD45MWkvrfwVpJcRx8QoOdbfrVG6Uxi4WlYvI9LlhUyGOswYQte8blnZg6jQEpcGYNe7UaU9oIx31-F25jifLV6Sc5xC0Uu2m7sixxUshji0IrRpEpuI99zpQsuj5_jpUVZZoX6DzJ4AtmWeA8aBfO6Wf3sCbtng3Z_Z1zhm1R-2oW7ztdaLhUtlp5uEz3ckKRboq7WLrSX3juGlAT1O_jZp-Llxh0lxSLLPMQVU2Zy-d97SJeHdOmt1Bvd7DI9zBNz4nEzonqWXpHqwL8Z0YoTJKTonJZBo7_kzt4erh8Zv63j9dF-L9x7_xBxqdf2yDEKr-j8aQr2TI19aQtjkbArxpz8mRh6_f1HeypD_FNrU2XLcmDKQbO_oAr3ky7xa5v3xDCVnQ9m7Nfba2snS9svnODZoqoFu3G3euvtz4Ua9lKt8chrtwGPKftvvqx7xDQP_T8he-dSfCkhfoe-vbGfILCzjk7U2AGboYukm3d6gl7ZTWz0TwvSIRK75lJrM4XITh8oaHSbiDJjczHk6T-HXJw9ksDKdBdjYPQ5GExQvRN--L0dmZbTsrD1hA_O9k3mIaQALkan4-Wt2EUVgZRlHTH_IJs4h5ppEfXgpZ65M2dmcW0BfibLAKjt3MzwaJCKPV8oVR5KM7iPb90zh3ZteztBnXQr3r38w62RBugHQ7I3qHCBvM1hroBcQ3IMGBpWhkkzkd50m4Gp8Ju75w0nMyyNPt89QP3ncez275VSy8goUeWKf5-KfvW5PeQRP2_Jrf14IJ8VnkdErFDrB7_gYN66iB5fgilMxaw6n5SJa_IEm95ximoqWbGVv9guT1YtGXZJ2LgWR4GKT1y6CoNXG-eGF5arTaUlfg4Yo34awTS8KfvyWwHEgsGxY4ev8KtrdXuKbCZvTAFuMUXv6ai3GbHpYesOKV2KOd_Dwg4QgL27RlZ0grPZ6F5XN29uaUuXSHOE6H3m5MVWTR22Q5je728mWooydyzQzNk1YkNi5vKGGJ61l_S9wMReR-Y0xMxfCed93TMRPDjMpttWGB1SrU3tmbVJ3WJ9ehOnccX71gUkcgbOtkIc431gjAK180z5mlNf_B1A9eVEOfYWWt15tnuPhk0_wfUu8uuIf4Mfo_)

The link carries the whole source in its fragment.
