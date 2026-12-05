# The House of the Faun, Pompeii

**A house that fills a whole block of Pompeii, drawn after the plan in August Mau's *Pompeii: Its
Life and Art*. Fifty rooms are written as rooms; one statement walls them all.**

![The House of the Faun, plan](plan.png)

The House of the Faun takes up the whole of block VI.xii in Pompeii: four shops on the street, two
atria, two peristyles and some fifty rooms. It is named, Mau says, "from the statue of a dancing
satyr found in it". August Mau's *Pompeii: Its Life and Art*, in Francis W. Kelsey's English
translation, revised edition (1902), gives the house a chapter, XXXVI, with a plan, Fig. 137 on
page 288, a printed scale of metres and a lettered legend. The book is in the public domain, and this drawing follows its figure and its
text. The 1902 edition is on [Project Gutenberg](https://www.gutenberg.org/ebooks/42715).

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
| The block | "approximately 315 by 115 feet" (96 by 35 m) | 92.0 by 33.3 m over the outer walls | 2598.85 m² for all fifty rooms (2889.05 m² to wall centrelines) |
| Tuscan atrium (B) | "approximately 53 feet" long, "the breadth 33" (16.2 by 10.1 m) | 14.8 by 9.0 m to the wall centrelines | 122.69 m² |
| Peristyle G | its depth "equals the width of the large and half that of the small atrium" | 19.6 by 23.4 m to the wall centrelines; 28 columns, seven across each end and nine down each side, as the figure draws them | 433.60 m² |
| Peristyle K | "occupying more than a third of the block" | 35.6 by 32.7 m, with a strip of small rooms at its far end | 1094.77 m² (1139.72 m² to the wall centrelines, 37% of the block's 92.0 by 33.3 m) |
| Tetrastyle atrium (b) | four Corinthian columns | 11.1 by 10.4 m, four columns | 104.84 m² |

The figure's sizes come out under the text's: the block by about 4 per cent in length and 5 per
cent in width, the atrium by about a tenth. Mau gives both figures as approximate, and the drawing keeps the figure's.

The text names seven windows, and the source draws each where the figure puts its wall: the
tablinum's "broad window" on peristyle G; the "large windows" of the dining rooms E and F on the
same peristyle; the "large window in the rear wall" of the ala C', into the small atrium; the
exedra's window "extending almost from side to side" on peristyle K; and the two windows beside
the narrow door of the dining room J. Their widths are this drawing's reading of the figure.

Every room carries the name in Mau's legend (shops, fauces, alae, tablinum, dining rooms, exedra,
kitchen, wine cellar, bedroom). A room the legend leaves unnamed carries its letter, and so do the
smallest rooms, whose names would not fit (the broad niche v among them), and the two peristyles. The sheet's notes table repeats what is printed and what is read.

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
The street doors and the shop fronts are openings on the rooms' outer edges. The 76 columns of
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

Under `@chanmeng666/archlang` 1.71.0: 50 rooms, 2889.05 m² to wall centrelines and 2598.85 m²
net; 52 openings and 7 windows; 76 columns. The block is 92.0 by 33.3 m over its outer walls. An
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

[Edit this plan live](https://playground.archlang.uk/#z=rVpfc9s2En_Xp9iRH2xfGFYkJVlK5m4muSRtLk2v02bavjUQCYmIKVAFwMi6m373mwVAiIBIW-qcZxJb1O4Pi_1PYK_gU0nhu7qRFOo1qJLCO9LwCH6stzvKGNz88j5-YOw2hjeC7DmQtaICXjWbRir4SBpH-QLeKwnfszUFwgt4JVQ0ugIlCJcVUbSA1QHeCcJzJuHXGD7QStJDBIJ-ZZIWQAumWM3hJllO0tsI8pLscKXffvvtl_cRvGObGJLsLoLxjxXhraxlR_DRlRZ9HOn1jZwfSXMtQdEHBTU_crwYXY2uAPSDVVXn926bYH_GZLcT9QPbEkWrA2TJDOVPkhmsKVVjx_2pkTnhQJRgzTaC173cs8xwQVXzTQRjvaygpFAlZNkRbEcFk-pQUfgWjj9MSSjoTpUwpn80pJKads-Q26qhImJj1F6SCh8RdVTKYz9yS6rKSt8nx4cO7bjO82Z3YHwD21pQXIUDAVUyUbSCaGWOtXZbi8FOMK4kEJA5qbSxtlQJKiOYgKohnRiD0a9UHECy_1BY0areA5OGA8EN-pptGoFbWh3MHldEvEABJBSC7BnfXEtAvTK-ieFnwyzrqGPnvN5SCXWjgKzw_2WKYFkG2wjI6AoqplRFoeGF857A9nCznGueGWxvjegI33rAHhWqav07sosk03hhpF7GE9gC2RDGpQIUfJZZARD7JaxqY1X8ymxXAhE08KhxrMNW1PVWjq4gJ0IctBSc6O2tregV3VBevASiSTWoeQQVJV-phIYjRxFBLUDVtfWHdS3Q60ZXGg9ujL_WpADO8pLCV4xPIgSjUntnRZWi4qgLta-PPmTkz0lVmRygSsqEjEdXegtmj62P8Bp4LVQJu5pxFXfDd9coaSJHKoFmIMrsWNPjlpzDMy6bioxbCkGJaP1T0rzmxVG4CGS7JJNoNs3ANqWKgJhAkyWuJst6j0Kj2N-9hY9vP3337zcdK4BiFT36WQSU5KX2So6wqCX0CHkNOeVK0IpxjADUWM1R6M_6a1iLemsQP4NURNEt5cqwIvr2BcwnE9hu0YUlK2gE05n-vKJqTyk3vDG8gp_qLeGjqzZF7iiXxgtUbX-Xom42JRR1LfbkILUwe1YYYsY3UmvHxGVec05znaEZUqLESPY5AgIbsoM9UyXar6JkbfSS11Wz5bJVfegUzmJeEkJnGV2hTjBUdzXH7e8qkhvn-byuxWeo6npnjfH9-9dvf_r0_u3PZk3rG2tRozuJBjMzZp6KcFcBjMu9hJIKasyE6riWhgsY-r38o0GvtQ5hTSrNJwsuFd3F8Ku2DNIaW6PP7bXScDGW33MqJZUx_FCr0ZUheqFh2HZXNV8ZifyUK69hQ0SB1kIVbRoMLWmIpCKs_XtFVIkyM6XQVKMrF333TOUl5dcSSkqEKmN4JfLye6KzY17S_F7qCC_IoUJP14wtjt7KXjClKNdUmBS3dUEFN57k1LCihXajH9zCBUOvMc71PsJU6nxMB_3R07SXm2DthKLOExWR2A4QiaWsksekghvWH-z-kKRRrGLqYJ1-tMPOYPx4QzOG_44AGo4Rud2OAHZkhw1NChXhhczJjo7AlqrkRTqZjMAmCJ0W9HclLZqqTb9gU6qmU1TC-PJGCZSI4V18Xl8Uhz1RPIbx22P19OumK8Org85COtNiWfSL8XAZ7eTgDcOacSymRNoC1y2RylnM642OxMeKp1Dyn9BdTN1a1xUW_t7axdRZNUsj_dXq9K2m-YBSnSaTY4xj5O9QgJ4soQO9DfNjiNuQjlwIt_EWj0cAJM8_MWw7hny328yik1umN1TmAsavbI5fs6rCACSwL-uKWn8jvM1fYcejDR_DOxuM7X5tmqzoWkWurKzrRmAR3Nn0syZNTlG3pADGrQZMGxqYHXtx-EqlYisMGkdszKaoEsT0mpZhRbGuAVMxvKYl67RXxJiPrCrGm60taTX2oM6cL2FFD1jhman99IEWgnRJtYzCSztYqWrOSUELayinyrB_sJrUxQ4dc49fmJ2YNoBgi6_dbk2ErtvxeDTSbfWWmrw3vpqtpvNsrp9XVMFH-Dskk8kEAEzl05aJgHHMUCN8-vz58-dGGFwlak11g0a61RUdhbzRKepWU5__MwIbYcXf0cAJ1rCbNJ7C3-BjBEm8xD9uTW65uYtT_fHh5i5OzBcVWdEKxj-X9Q6ScQfN-gjCZfFkZvA8tHk8m1m4LM48uHeaeRwIl1q0uRUubbksngWbBWBatjQEyzTY1NBGkNwZ2BasBXm4mRtl-HBZF-7o3wZyYSDTaRdwEbebTQPAX1r2MTSSSsAW8RBIO9XQs3hqFZk6qQz6NE5a-IU1kifv1DONsfLSKdK3cuYkndq_HFRF6a6t8h6iMU2SGbfogVxcDGkMlMwNUg_k3aWQpCK_742DTwb3PiToq4p4WDbBdfUY2CSZOrClB-XlSG_P08AwMx-xu-f5mWqctZbJ-jGnNpIvwEQ95gb2zmWKs2FDRVbkdxM4aRLP-sFSa6QnwaTCswlPh-lkQIP-XpEx3KcuT4H6fLgkcdtMJkFYfwqLWxd6Ewg5HzS0h6nbpU0XqPSBssmwx6SnUKUHlQZ7DcG6Nu0Duz5xkjTwkhCxa9j0McOyNmwHRJs9vk_WxTJvKq3TTQdq3Sw-1pM7D_HN8U3H85a2NfFhT-rKEOwny98j6joUNfMr3xF0fp6s9wGg79VHuDRIglqZ912kKkRyLKdYi1OsytttiDUb2uYsaD80VuFhGddLB-Ji-pi3FJ4ju2bRVM1s0usuyfK40SzIBD8eT3a7wFsPL9xsF_BURM-aPPWR7nykVhzs2vzOiHsb5QYlc-oPcNJO9xfgdGHMqzoizVx6CyVybZ_vra-JKm0TZF_uA9w0AM6Sftj5-bDuQAGBF0MSLwd2_sFwD6LntKqIMH3h3RD4nUteIfyvDI_CNIZdAisc2dDTHPHFLDLU1B0T5Cxw-YEUYV-efFDX9oegd0Fwv9XcPamMhWJOh-ScBzHeldPoAs-IuoEaQKcDsqaBknVA7TwXtqdbAd5J1u0v0q8Nd7-Qpv9cLF1XO2nNYcPe9YxhFtl7saqP4gOozC81qXuF8ZP41y5QE4IsQpCj2vwutvGKXwDT9nKnoenLorzuLQTxIdx20iC-vRdFPGa8pxSP9QK0oBJnLr_67vDGAXgNmz4aOAHNJiHostcnvrXsvYUlhV1dHTZ4zjebuT69VffNcnLyCtR95hyo16u6srrmubNMFnbUx2L1QZ9RhDcTQB8UFawW-i5iR4QyR5R4E4GHq6DPW45HR_YYAA-CzCuTubu0xaSHITklTgaJ00uIswuI7bviqdiLAfDpJZLMLpSE9kky6ac_9qEhy3SI5dgRd6_HEifZOWxGYedxrB0HfYrDvmviQaB-GzPk2RC5fQEMyAfROyc3JyzTfpbN-ejmxmLzJFl6PmT7VhXQDzoD64Ee8LP786WozictekhnA6RmX8V5kNunyLp9e4d-MAh4eh4u98hsHj4lczdWZ1GatTXPE9SuX_VkHbBp236es68ObacyPWEz1yn1cz2eBr5cyNa2pH1J6qncxvrXmg16z4W50NQK05a1FhwoFbZ36xMnG9Jzc6Gq1IX0coh-wLG6XdZFCx37qMfZ_gyuPvaMF_Vedi8kC7wAYysqL7zycBcfZgilrZfXEsZmzsWsNW7vwjqDWS_1g7G56rIijdvrIeNpGtd0Sm_1Jt8hDlM9rHjH4-6YsM9yUKQi8M_rKLgv09Cmor_sXHBdyxZvjL0ZL_Q1YLWtpTJ9m75SU7X-3bOrDy8NcOeGtNW2vY4zw0UCb7zQ8P6GTT_7Lz2CwYQxpLkwxUtlDX1ysdwimGmMGNtMswPvhGVirztu2xjHD2bGyvWd_azuONVz47NYk3k891bNnmRN03jZ3stM_HUXTzJ3Ov6kyzu_iLeVwK18Ae_cXs89yutHo72BRGf4a9HXE4127kifjBHGfzee1r5BxHjZiYLjBBUVbd9js0WHFx3W8br-rp_9mN46ABiNDkDGwkzJnHBOA04kxgvU_pXsy-YpfTpEH0pm6bML6aeP0_tmbYe2_h8Wbc3aGeRi2GDc5A8R5IcIilv7vuh72nFwCgr4BlLAoUfBSAW7Guum4QG4yR_gmSaZIt4tEJHrh8-7DwUpWGOQpo7i2RCFhv5zZP6Z6tAdT8OJq7oRmK70wAnm70kcp1YmfPYleAbtrvEicwrPwNwJslsTenhWvIBnYM42vtin7ZlCjzidWqRnFN2AD6ZYnHh5AVKPn5Fc1FKaCTfKiwg4HiUW9Z6bZ3pSQc8Qauy8FpwKCbIkghbhDu_sbtq9ZFO9l8S8xDP4BuZW9Fl7-e1y95mMaWIOmnzOP0cdtSZxvPAFydxVwc1M6zGZ6bb5C3wDi9tHBJnO20O98xj7DPBBT00JRfu0TStthR59h7pNskC580k8gWd4XJVYHSXpbZup01a2HuU-wpgu48kJZ6jcZOJLovGMknDhZ3i3s7BKSia3w5Is7toxgPMYu71ewbaUS1b_P7OQ6fVeaRPoXlIPSNlpnnYa0Q6A4kSPnmVxg10kv2_bFd2o2SEcfYKhza7RmZtJRqKhgToZuRE8C88pEVQqUJSb2W9iBoDQTQq2xQNYq8vntlrdPv_HzXJ68hTn_SRVOFaPzfF4iWcC-kRfwyzdtcDcgbSXKO4IPoDIMC1tzQSTnlCz7iHqLzRXA_NqY02jZ-B-Xx1g3I6fjrWh_xz9Dw)

The link carries the whole source in its fragment. Move a room's edge and `walls from rooms`
moves the walls on both sides of it.
