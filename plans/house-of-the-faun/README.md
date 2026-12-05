# The House of the Faun, Pompeii

**A house that fills a whole block of Pompeii, drawn after the plan in August Mau's *Pompeii: Its
Life and Art*. Fifty rooms are written as rooms; one statement walls them all.**

![The House of the Faun, plan](plan.png)

The House of the Faun takes up the whole of block VI.xii in Pompeii: four shops on the street, two
atria, two peristyles and some fifty rooms. It is named, Mau says, "from the statue of a dancing
satyr found in it". August Mau's *Pompeii: Its Life and Art*, in Francis W. Kelsey's English translation
(1899), gives the house a chapter, XXXVI, with a plan, Fig. 137, a printed scale of metres and a
lettered legend. The book is in the public domain, and this drawing follows its figure and its
text. It is on [Project Gutenberg](https://www.gutenberg.org/ebooks/42715).

## What Mau says, and what the source does with it

Fig. 137 prints a scale of metres, 0 to 20, and no other figure. Every size in the source is
scaled off the figure by that bar, in metres, through one constant:

```arch
let M = 1000   # one metre, in mm
```

Mau's text gives a few sizes, each "approximately", in feet. The table sets them beside what the
figure's scale gives.

| Part | In Mau's text | Scaled off Fig. 137, in the source | `describe` net area |
| --- | --- | --- | --- |
| The block | "approximately 315 by 115 feet" (96 by 35 m) | 92.0 by 33.3 m over the outer walls | 2598.22 m² for all fifty rooms (2889.05 m² to wall centrelines) |
| Tuscan atrium (B) | "approximately 53 feet" long, "the breadth 33" (16.2 by 10.1 m) | 14.8 by 9.0 m to the wall centrelines | 122.69 m² |
| Peristyle G | its depth "equals the width of the large and half that of the small atrium" | 19.6 by 23.4 m to the wall centrelines | 432.97 m² |
| Peristyle K | "occupying more than a third of the block" | 35.6 by 32.7 m, with a strip of small rooms at its far end | 1094.77 m² (1139.72 m² to the wall centrelines, 37% of the block's 92.0 by 33.3 m) |
| Tetrastyle atrium (b) | four Corinthian columns | 11.1 by 10.4 m, four columns | 104.84 m² |

The figure's sizes come out under the text's: the block by about 4 per cent each way, the atrium
by about a tenth. Mau gives both figures as approximate, and the drawing keeps the figure's.

The text names seven windows, and the source draws each where the figure puts its wall: the
tablinum's "broad window" on peristyle G; the "large windows" of the dining rooms E and F on the
same peristyle; the "large window in the rear wall" of the ala C', into the small atrium; the
exedra's window "extending almost from side to side" on peristyle K; and the two windows beside
the narrow door of the dining room J. Their widths are this drawing's reading of the figure.

Every room carries the name in Mau's legend (shops, fauces, alae, tablinum, dining rooms, exedra,
kitchen, wine cellar, bedroom); a room the legend leaves unnamed carries its letter, and the two
peristyles are called by theirs. The sheet's notes table repeats what is printed and what is read.

## Fifty rooms, one wall statement

A Roman house of this size is mostly rooms and the walls between them. The source writes each
room to its walls' centrelines, so that the rooms tile the block, and then walls every one of
them with a single statement:

```arch
walls from rooms exterior 600 partition 450 {
  open between fauces and atrium width 2.2 * M
  open between f1 and atrium width 1.2 * M
  open between f2 and atrium width 1.2 * M
```

Each `open` cuts a doorway with no leaf between two rooms, as the house has: 45 in all.
The street doors and the shop fronts are openings on the rooms' outer edges. The 80 columns of
the two peristyles and the small atrium are one component, `pillar`, placed by `for` loops.

## Liberties

This is an illustration drawn after a published figure, not a record of the building.

- The street fronts run at a slant on the figure. Here each room's front is square to the block,
  so the fronts step.
- The walls are drawn at two even thicknesses, 600 mm outside and 450 mm inside.
- Not drawn: the impluvia, the peristyles' gardens and gutters, the stairs, the bath's fittings,
  the kitchen's hearth, and the two columns in the exedra's open front.
- ArchLang's checks for daylight and fittings are written for a modern house. The bedroom N and
  the dining room I, lit through their doorways from the peristyle, are classed as halls, and the
  bath and the kitchen as utility rooms; 39 rooms with names a modern house does not use are left
  unclassified, and `lint` says so in its coverage line.
- The figure prints no north point. Mau's text puts "the street at the north end of the insula"
  at the rear of peristyle K, so north is to the right.

## By the numbers

Under `@chanmeng666/archlang` 1.71.0: 50 rooms, 2889.05 m² to wall centrelines and 2598.22 m²
net; 52 openings and 7 windows; 80 columns. The block is 92.0 by 33.3 m over its outer walls. An
A2 landscape sheet at 1:200, with the room schedule, a legend and the notes.

`validate --strict` and `lint` are both clean ([lint.txt](lint.txt), [lint.json](lint.json)). The
lint coverage line lists what it did not check: no main entrance can be named, there is no site,
the plan reads as non-residential, and the 39 unclassified rooms skip the room checks.

The 3D preview beside the plan comes from the same file. The roofs are not modelled.

## Reproduce it

```bash
npm install
npm run render house-of-the-faun       # plan.svg + plan.png
npm run overlay house-of-the-faun      # plan-annotated.svg + .png
npx -y @chanmeng666/archlang validate plans/house-of-the-faun/plan.arch --strict --json
npx -y @chanmeng666/archlang lint     plans/house-of-the-faun/plan.arch --json > plans/house-of-the-faun/lint.json
npx -y @chanmeng666/archlang describe plans/house-of-the-faun/plan.arch --json > plans/house-of-the-faun/describe.json
```

## Open it in the playground

[Edit this plan live](https://playground.archlang.uk/#z=rVttc9s2Ev6uX7Ejf7B9YViRlGQrmbuZ5JK0uTS9Tutp-y2BSEhETIEqAEbW3eS_3yzeREKkLd3UM6ktavfBYt-JRS_grqTwQ91ICvUKVEnhHWl4BD_Xmy1lDK5-ex8_MHYdwxtBdhzISlEBr5p1IxV8JI2nfAHvlYQf2YoC4QW8EioaXYAShMuKKFrAcg_vBOE5k_B7DB9oJekerpLbxeI6grwkWwT-448_fnsfwTu2jiHJbiIY_1wR7kQrW3KOLrSk40gvZ8T6SJpLCYo-KKj5gePF6GJ0AaAfLKs6v_e7AvszJtutqB_Yhiha7SFLZihuksxgRakae-67RuaEA1GCNZsIXvdyzzLDBVXN1xGM9bKCkkKVkGUHsC0VTKp9ReF7OPwwJaGgW1XCmP7ZkEpq2h1DbquGioi10XJJKnxE1EEpj_3IDakqK32fHB9atOM6z5vtnvE1bGpBcRUOBFTJROEE0coca-06i8FWMK4kEJA5qbSxNlQJKiOYgKohnRiD0a9U7EGy_1BY0qreAZOGA8EN-oqtG4FbWu7NHpdEvEABJBSC7BhfX0pAvTK-juFXwyzrqGXnvN5QCXWjgCzxv4sUwbIMNhGQ0QVUTKmKQsML7z2B7eFqMdc8M9hcG9ER3nnADhWqav07sosk0_jWSL2IJ7ABsiaMSwUo-CyzAiD2S1jWxqr4ldmuBCJo4FHjWEepqOuNHF1AToTYayk40dtbWdEruqa8eAlEk2pQ8wgqSr5SCQ1HjkIjMCq1r1VUKSr0zjBeSwpqVx98wsiTk6oyIaxKyoSM4Hutig_x6ELLZoR3xuc18FqoErY14ypux-W2UdKEhFQC9UuU2YqmR1m9JzMum4qMHYWgRDjHkzSveXGQMgLplmQS7aEZ2LpUERATQbLE1WRZ72SsPfbuh7fw8e3dD_9-01IvKFbRgwNFQEleanfjCIsKQ1PLS8gpV4JWjKNroy5qjkJ_1l_DStQbg_gZpCKKbihXhhXRNy9gPpnAZoO-KVlBI5jO9OclVTtKueGN4RX8Um8IH1243LelXBrzqtr-LkXdrEso6lrsyF5qYXasMMSMr6XWjgm4vOac5orVHBWlgT8j2ecICKzJFnZMlWi_ipKV0UteV82GS6f60Du8xTrZBb1mdIE6wRjc1hy3v61Ibrzo86oWn6Gq6601xo_vX7_95e7921_NmtY3VqJGdxINplxMKRXhPrUbl3sJJRXUmAnVcSkNFzAMFflng-5rHcKaVJpPFlwquo3hd20ZpDW2Rp_baaXhYiy_51RKKmP4qVajC0P0QsOwzbZqvjISdXOpvIQ1EQVaC1W0bjDKpCGSijD395KoEmVmSqGpRhc-xdwzlZeUX0ooKRGqjOGVyMsfiU57eUnzewmrWkBB9hV6umZ0OHorO8GUolxTYbbb1AUV3HiSV8OSFtqNfvILFwy9xjjX-whzpPcxHf0HT9NeboK1FYo6YVRESlpg8JWo2kPmxA3rD3Z_SNIoVjG1t04_2mLJHz_emIzhvyOAhmNEbjYjgC3ZYmOSQkV4IXOypSOwNSh5kU4mI7AJQqcF_V1Ji6ZyeRVsrtR0ikoYn9_wgBIxvIt7-5s47G3iMYzfHqpgt_75crrc66SjEyuWt25RHS6HrZS7Zpj7D0WRSFuo2qVOeQN1epwD8aFyKZT8F_QOU39WdYUFvLcGMXVi7Xmi8rhyMzZ-0c0Ph7DFYN7SIuoLfB27LnIPUWujNPJR6UIoHo8ASJ7fMWwRhtyx3Xii31qmN1TmAsavbNpesarCmCKwK-uKWhci3KWksDvRxo3hnY0vt1-b-Sq6UpGvFKu6EVjXtjajrEiTU9QtKYBxqwHTMgamxb4ZvlKp2BLjwBObRK6oEsT0hZZhSbFUAVMxvKYla7VCxJiPLCvGm42tUjX2i96cL2FJ91i0mSnn9IEWgrRJtYyik0mw-NSck4IW1lBelWFLYDWp6xc63w6_MDsxlZ1gO67dbkWELsXxeDTSLfCGmlQ2vpgtp_Nsrp9XVMFH-Dskk8kEAEwx05aJgHFMOiN8-vz58-dGGFwlcqa6QiNd6yKNQl7prHOtqU__GYGNouLvaOAEy9JVGk_hb_AxgiRe4B_XJn9c3cSp_vhwdRMn5ouKLGkF41_LegvJuIVmfQThsngyM3gdtHk8m1m4LM46cO808zgQLrVocytc6rgsngWbBWBatjQEyzTY1NBGkNwYWAfmQB6u5kYZXbisDXfwbwN5ayDTaRvwNnabTQPA3xz7GBpJJWDXtw-knWroWTy1iky9VAZ9GicO_tYaqSPvtGMaY-WFV2TXypmXdGr_8lAVpVtXuDuIxjRJZtyiB_L2bEhjoGRukHogb86FJBX5tDMOPhnc-5CgryrSwbIJrq3HwCbJ1IMtOlCdHNnZ8zQwzKyL2N7z_EQ1zpxlsn7MqY3kMzBRj7mBvfGZ4mTYUJEV-WQCJ03iWT9Yao30JJhUeI7Q0WE6GdBgd6_IGO5Tl6dAfV24JPHbTCZBWN-Fxa0NvQ6EnA8auoOpW6J1G6jsAmWTYY9Jj6HKDlQa7DUEa9u0D-zyyEnSwEtCxLZh08cMy1zYDog2e3yfrI1lXj6c000Hat0sPtSTmw7im8PLS8dbXGvShT2qK0Owd5a_R9RVKGrWrXwH0Plpst4HgF2vPsClQRLUyrxvI1Uhkmc5xro9xqo6uw2xZkPbnAXth8YqOljG9dKBuJg-5i1Fx5F9s2iqZjbpdZdkcdhoFmSCnw-nsG3gTQcv3Gwb8FjEjjV52kW66SI5cbBry46heGe33EBl3gYBWNpqAfvA2ljmPRzhZj7RhbL5BrDrt6-JKm07ZN_cA9w0AM6Sftj56bD-tACBb4ckXgxs_4PhHkTPaVURYTrEmyHwG5_GQvjfGZ5zaQy7BNY6sqbH2eKLWWSovTukylng_APJwr5GdUH9C0AIehOE-VvN3ZPUWCjmdEjOeRDtbTmNLvAAqB2yAXQ6IGva58Lbjgvbo6sA7yj_9pfr14a7X0jTid4ufH87ceawCcB3j2E-0WLuOlHL8pKGeFm38qT-jaab039C3jZYEwLdhkAH_S2OBWs6RTHAcj3ecaD2FBrVae1CpC6O31wahLxG6rxK4tniPaV4lhdABrU68xm46yZvPECnpdOHB0eg2SQEXfT6yveWvbf0pLCtq_265nA1m_lO3mn_ajE5eklqP_OO1ettbVl9e91aJgt77kM5-6BPMcJxBNAHRQWrhR5AbIlQTE8DcPyAJ6qgT2QOh0v2oACPisxLlZlE2krTw5AcEyeDxOk5xNkZxPZt8ljs2wHw6TmSzM6UhPZJMumnP3SqIct0iOXQM7dnYomX7BQ2o7DTOFaegz7FYd9G8ahQv68Z8myI3L4iBuSD6K2znSOWaT_L-nR0M6ZYP0mWng7p3rsC-kFnYD3QA352f7oU1emkRQ_pbIDU7Ks4DXLzFFm7s2_RDwYBT0_D5R0ym4ePyfyY6iRKs7bmeYLa97EdWQds6trSU_bVom1Vpids5juofq7H08CXM9lcq9qXpJ7Kbax_rdmg95yZC02tMJ2as-BAqbDtXJ842ZCemzNVpc6kl0P0A47V7rLOWujQRz3O9i0YjuwYL-qdbI8lCxyRsSWVZw5F_GjE3Dxx9fJSwngpalLYtcZuWta6ZvVSPxibYZgVaewGSMbTNK7plN7qTb5DHKZ6WHEK5KdQ2Gd5KFIR-OdlFEzUNLSp6C9bI7BL6fDG2JvxQg8Kq00tlenb9NBN1fp3z64-vDTArRmq07Yd2JmrQgJnYmj47oZNP_svfe-CCWNIM1LF0bKGPhovOwRzBSPGNtPsoHMGM7EDkWsX4_jB3JjyfWc_qz9w7bjxSazJPJ53Vs2eZE3TeOEmN5PuurdPMrc6_qTNOz-L10ngVz6Dd24HeI_ydqPRzijRGf6_6OuJRnvZSJ-dEcY_GU9zbxAxjkNRcLw2RYXre2y2aPGiw3pe39_1sx_SWwsAo9EDyFiYqzFHnNOAE4lxxNq_kn3ZPKZPh-hDySx9dib99HH6rlndTa2_wqLOrK3bWwwbjKv8IYJ8H0Fxbd8Xu552uC0FBXwHKeAVRsFIBdsa66bhAbjKH-CZJpki3jUQkeuHz9sPBSlYY5CmnuLZEIWG_jYy_0x1aN9Jw2tWdSMwXeGNKIb5exLHqZUJn30JnoHbNY46p_AMzNSQXZvQw9PkW3gG5oDji33qzhR6xGnVohdAjWua_E5yUUtzS4fyAq9y6DK9szc-8OoC0skI8lpwKiTIkghahLu5tZI7ubOpljsxL-wMvoMbK-bMjcJ9nj6RMU3MGVOX89uopcIkjhddQTI_OLiaaZ0lM90if4HvYHH9iCDTuTvYO42xT9kf9D0pofQrmFG0vjBIeREBrfQtP61r_dQrO9RtkgXKnU_iCTzDo6nE6ihJr11WTp1sPcp9hDFdxJMjzlC5yaQricYzSsKFn-Gk59YqKZlcD0tye-MuBZzG2O7rCrahXLL6r8w4pq97pU3QutXjLhrau514s0ffaXEXvNyNHteYtExv__8AbXUNzvydYywVaOOCbfDg1CriuS0r18__cbVInBn9U7yeJ6mCiWNc-JP8uWdzcw9_au6Z8MKRvlBm7SfqLzRXA9fLxppGX1n7tNzD2F0AHWtLfBv9Dw)

The link carries the whole source in its fragment. Move a room's edge and `walls from rooms`
moves the walls on both sides of it.
