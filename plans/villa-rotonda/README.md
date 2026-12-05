# Villa La Rotonda: the Piano Nobile

**Palladio's villa, drawn after the plan he published in *I quattro libri dell'architettura*.
Every room size is a number printed on his plate; the source writes one corner and places it four
times.**

![Villa La Rotonda, piano nobile](plan.png)

Andrea Palladio began the Villa Almerico Capra outside Vicenza in 1567: a square block with a
round, domed hall at the centre and a columned loggia on each of its four faces. It has been
called La Rotonda ever since. Palladio published its plan and elevation in the second of his four
books on architecture (Venice, 1570, Book II, page 19). That woodcut is in the public domain, and
this drawing follows it.

## What the plate says, and what the source does with it

The plate prints the rooms' sizes in Vicentine feet. The source keeps them in feet, through one
constant:

```arch
let F = 357               # one Vicentine foot, in mm
```

| Room | On the plate | In the source | `describe` net area |
| --- | --- | --- | --- |
| Loggia | 12 x 30 | a `patio` between two side walls, 30 feet clear | 53.53 m² (an `outdoor`, not a room; it runs out to the top step) |
| Stanza (the large rooms) | 15 x 26 | `15 * F` by `26 * F` clear | 49.71 m² |
| Camerino (the small rooms) | 11 x 15 | `11 * F` by `15 * F` clear | 21.03 m² |
| Andito, east and west | 6 wide | `6 * F` clear | |
| Sala (the round hall) | 30 across | a `room circle`, 30 feet across inside | |

The plate prints no wall thicknesses. The drawing uses 1 1/2 feet outside and 1 1/4 feet inside,
which is what makes the plate's rooms add up to a facade 66 feet (23.56 m) wide. The north and
south anditi then come out 8 1/2 feet wide, a width the plate does not print. The depth of the
steps is not printed either: they are drawn as deep as the loggia. The sheet's notes table says
all three things.

## One corner, written once

The villa is symmetric about both of its axes, but not under a quarter turn: the large rooms run
along the north and south faces, the small rooms sit on the east and west faces. So the source
writes the north-west corner once, as a component (a stanza, a camerino, a service stair and the
walls between them), and places it four times by reflection:

```arch
place corner() as nw at (0, 0)
place corner() as ne at (S, 0) mirror x
place corner() as sw at (0, S) mirror y
place corner() as se at (S, S) rotate 180
```

`mirror` is a real reflection, so door swings and the service stair's turn come out mirrored too.
The four porticoes are identical, so `portico()` is placed four times by rotation. What is left at
the top level is the shell, the four anditi, the sala and the four arcs where the anditi open into
it.

The doors of each corner sit on one square round the sala, 9 feet in from the faces: andito to
stanza, stanza to camerino, camerino to andito. That is Palladio's enfilade, and the source says it
once.

## The sala

The round hall is a `room circle`, so its area is computed from the circle, not from a polygon. Its
wall is four arcs from andito to andito, one in each corner component, and four short arcs across
the mouths of the anditi, each carrying a cased `opening`. The diagonal dimension through the hall
reads 10710: 30 feet at 357 mm, from wall face to wall face. Palladio says the hall takes its
light from above, through the dome, so it is classified as a hall and has no window.

## Liberties

This is an illustration drawn after a published plan, not a survey of the building. The built
villa departs from the plate in several places, and the drawing follows the plate.

- The four service stairs are spirals in the building. ArchLang has no spiral stair, so each is
  drawn as a quarter turn of winders in the corner the plate gives it. No storey height is written,
  because a stair that small could not climb a storey as tall as the stanze; `lint` says so in its
  coverage line rather than passing it silently.
- The steps are three flights side by side, because a flight runs along its long side.
- The columns are round: each is a closed run of two arcs, a wall whose faces close into a solid
  disc. The `column` element draws a rectangle.
- The real villa is turned 45 degrees on its hill. This sheet is drawn square, north up.

## By the numbers

Under `@chanmeng666/archlang` 1.71.0: 17 rooms, 530.25 m² to wall centrelines and 446.59 m² net;
20 doors, 12 cased openings (the mouths of the sala and the loggias' side arches), 16 windows, 24 columns, 214.12 m² of loggia. The block is 23.56 m
square over its outer faces and 43.55 m across the porticoes and steps. An A1 portrait sheet at
1:100, with the room schedule, a legend and the notes.

`validate --strict` and `lint` are both clean ([lint.txt](lint.txt), [lint.json](lint.json)). The
lint coverage line lists what it did not check: no main entrance can be named among four equal
fronts, there is no site, and the stair checks are skipped.

The 3D preview beside the plan comes from the same file. The garden steps are not in it: a stair
that goes down from the lowest storey has nothing to climb from, so the 3D package leaves it out.

## Reproduce it

```bash
npm install
npm run render villa-rotonda       # plan.svg + plan.png
npm run overlay villa-rotonda      # plan-annotated.svg + .png
npx -y @chanmeng666/archlang validate plans/villa-rotonda/plan.arch --strict --json
npx -y @chanmeng666/archlang lint     plans/villa-rotonda/plan.arch --json > plans/villa-rotonda/lint.json
npx -y @chanmeng666/archlang describe plans/villa-rotonda/plan.arch --json > plans/villa-rotonda/describe.json
```

## Open it in the playground

[Edit this plan live](https://playground.archlang.uk/#z=rVr_Txu5Ev89f8Uo6ImkWXLZQOBK1SfxKKcild4JuKOoqnrOrpP44dg52yHQp_7vTzO2d70htHA9fiG7a388nu8z9hb8IaRkcCTn3IhCwzFbGJZBwaTkJbTfMTjXTquStQ_hSJWGM_iNSclKoTMY8-lSQT7aP-jD5YzDQjClQemxkDxrbUFp2EoBmzhuwOF3yVQ1HRbLsRR2xksQCk7hryVzzmiQYmwElFzKbWaKmXDcuaVh0MlHB4NuBv_R-gZOTxF_waYc8pf91lZrC05uubkHo_UcrPjCYcylXoGwwEAt52NuYGGEcrwErcDNmENyHM9w9T9EwZUTisOEcwedheCl6B4SLoDU06lgkPzlQ7iD3QF9tY6pLww6kpkp79LXEdzBcJ--FgwZqzR07JxJ2QXIc7iDfERfmSqF09CZ-U_4tw8rUfIMOLMOv8OKW-cXYpJBBwk1fh3YHQArjLaWCL30HHbcb9SC0rBiUoKbieJGcWu5JTlZDsxwyCH_aeg3rJfOipLTevh6z78WCt8ip1czUcyQmStk3JzdcBsl6vi2JbZbYGUJywU4DQwmrGAlh_19D4Wb8kqitHEzWsnqpZu1tjwXBOIpKPScIznwc02dZ4gnoVoUSs1xi87vtg-_Kp7KUWvkmrBRCS3sjg5gPvfKcvn2BC6uz85OLs-vPVljqYsbHG_v53PujCiAjZGQsUZy77jNaLWJXpqdiZblIdFCUg_bN0uFu5FaTenb2k6RJYiCn0gZwjQrnFdJ3hS6H9-HCw1a8dYWFNoobkgKRjjHFWhV8Az39qf_1un-mdH8hWQFL4lYcGLOLYzvwfCJ5IUTWkXNpmEQ5yKQWgFz0BlkMOg-NoTTkAscAgBzYYw2cPfIaFsBXiSj7x8bXWHTaKMdijr_eVBpOG1poY0TBSoAKrIoUegFkxlYDX-Gj53un8iqzZxAXKFVH65Qn4VtbYHkE4eLoxycXoDkt1wiAslrxqX0oiMkr7JBlmiXyHThrP86R3Fbr2nvTv9zcn55enLh1cw6vvBUV3pZcr7A_6RO3tUQGqqE4RwmUkxnDvWk5Eh8tMkxL9gSGRZGoP7ZoH5ICv2wld0RZZabW1EgGUyYNToYumDjuGltgVsaBXoCK6FKbqwnJooqMcKpuPWeYP6K3o6XQpZCTbc9tl0Iw6T3OmA4k60tuKWAg3xdGsVL2BtByaeGc4tWgITPhJQIh8Y4Iz8UrdgihTwLlrVc9FsUUto-iNXB6hB-o1D0nkJRG_7XAlgqxJ7PWwALtuAGjnLSI8OEawHYgkkO-WE-GLSgWoA-zHi5lMHIWwCST7kqaZDjFtpvkij3IEQ-P67Boo8xrQ3t8xjLPDMTf7shaL1CJ0Fub5PTa0P7ai0UkJIhZskXbobCdg39rFxrjJhh9X67BcCK4lI4yR-yPmtmAYEvkSHb1oMEjDfcFgbaR0GwwQnv7z8IyMPd_j7Mu8C8FawEOlYweqlKwOCJoZBG-niIdozS9sGSdspU7Seg0HI5R-UL9kZ4futaAWcF8aOy5-CIf8HfuJoFyRlZ6MToeWK4FmMfPtaU9eEE4YLlzLQs0dLqsJHhnqpo4Eltmmm_3WoBbMEFXwgGQt0ckqhn_A5umVxipoNR0zuQ1UxLDgsmuXO83wKyTe7pbG-Nxnv7u_sBb2dnZyd4NO2ySh2CKHb-7h9ZiINfMEF5TfrX_Nsi6puRmvSZTBOnXvip-_vwwsPUU12M1BkmCdyLBplePwWQ47D-7kOQWjMyH91X7N6GaScfLnFa3h-tzdsCfue4EdpQUhWGn74Pw4dr47cALWd9-Jvz388eGR4jybZNJ5z7XeR-eM8D_ATDMKE0y_l23IwUih_WEUnYdaPw6ZwXvo9FTH3x_0oYJulgUOJbtpQOOpSYSH5LETO6AsvmwR90Kepyyr4D5UneRYm2Y1IewhCZehc9UqBAG34fg-wueFtaC1KFFPMxqrLFXJBJ2ZlxjHeHcLB_MOqPuvWOfFg-TJPHQnJm1lOxDEJa2ki4-oHpb9_Da_g5aAAyu0dyxl-40IzJSTO_E05nwO4EmT-l3LVEIuYVavRGxAYmJX4eknZ1NePkwMK7oB0W5iSnTSoQd_EGd2H_Mq5zDi_gHHZwXy_g7ftuHHD1YMAVDrgihmLGS3ET4A7dKRrGTzDM4JiQ8H-P_l_ATvxIo-8fjr4Ko6_WR39d80SUZnn3ZoSaZjEjqHf3HL8UTXoAr5M16VUOr9dIIcdz-uYEx-b4BdMAkqUoXxNdtQOooijNnzN8zSSMjShuAs86J4MMTgZd6Jzk6Y-8Gz7lXSiktnyNC7h1HyuyRpb_Q_54C46WbqYNL2OeSaq7Q8oWVxPK1-eF1qYUijluUZUKPV9oxZWr83S_Q2TYh7PEV_ZguB9-pModfRuVydvWm9yKPMK6EaF28_C1WuO6uUblCr-1hq-3GjAfjp8ME2v2lNiaHMTxWg2P_z0Aqik6XLfzbRuYQOvQQlHvVp_9kM8KFsw4QR641j6kfV37oPPhLCgc_kBK37zvwtfNuKtn4KLaXh93oUOYV_5hHTd0Q-C5uGeBXvyxjln1UJ7Bg-OIeRzpbHm5XGJZ4VWZipQiZr7oSDOfKIW2jG-e6PSxv0YaTtpIFgXqjZ4BmoJBChocNawUSwvnNDiQTakh-qHIXSySo4ehblfnwxk5rS7cQec6_pZszCW0L2haGwCWmPiPeYmADeSKxxEZuReQjxNk_I2fAvJxmNb2yHoyEZSBJSQXmIwstLyfapUK5iz58V1mwAvIa2HGbSF0WLkQplhKSlFqSWOTSJuqw4K-NWS3Pj-PuVIGL2PDq87oKek_jMJ3OniXLKAHUThdWXlWN_sqpemnlQ9XEyFZyb0SIWnIoLK2Ga0gsXjm4CU5KeQ-NsHcDHw2a1cCa3xVEbUGKBTWGhEwVZrvA8Y9rEFWW0tpXP0QpNeMSGWqgMO9_sEowF6fBdhh8N2bgBOJN5LHQ2pHRndLpWOo62LUq5oe6y2PzPcjMQD0K-d_8QFeYySpwkb95RpeI60bvmCaNUTS6RXR5W0ZSmGQQL-_i6vKQYR-DnXCPmSI3YOLq2CPF1eYRAcGhQkSBaKmyYx08MVV1cfZ27QCoSeT8sh9nJq6oaRsYIfA0JEAmzKhrM9FvV90YGfMcOur6hCXBfF6Igz3Tb8xdyvOqZYI0G6lYxwUqtSr0DWKMsb1MCHCbZbc3sASd5Q2zfw0L6zJ0ijhloYnS9Ju81E_atbBaJDFjCDufDQY3I0GA3QEiWXVaKVejiX_nG7cj-uPtXN6jh4Qy5RhXi1z8g003If_i2hxu31qR0a03doYPJ17g8HdgaezYV01djFDPfPY2EAJMs1qsOFwFLa9Nxrc7Y0Gsd368lu4Y61vMB2ebKC5yYO9NRYkgKRP32k-f7f1XDWev9t2rprO3205Jw3nZmXylIbv03P0Vh0f6wQvhshYYFEOF6usxsODcJm-rEJmiJJHtEAIk9QrS2PlA0JsSkhYO-8mVKUPOCIhpNd4-YOErGpCMB_xBWQ3Puz4h5grxBeNBCJO-UFCeEJInqztH3qRkF5jzYojKXXPJWSLDmBJ3TgoLmHOv3zRGfASsEAO_VY8d51KbA1KkMs5h1KA1QuDR7ZSuDqjKfFsjY31LWUgVYKG8Liu9IZwnMHxQ1Iv6lRrFsqU2JygdmlIk7AtYZN0OulQIEcKZozA1jMUzGJfecGVUNN-UmqTKT1S72xMqp9rFl8fLGaft9hzVP_hYpsrrm8s9nT1frgYfy4bn67CuFgQH66HHkwriNJjDkaDf4XM5iBkKo3hth5unzB8VQ9fNYeHMLM-gdcT-OYJTQdfHyn-7U7Lt1suvgOgFe_DUUxZ8tCk9EeAqsSO7YqO-UJ6JOK5H3X9MrI1Qq9ewkJwgyec43tqE5pi9gqsuINTrUQRTjosDNNOsLfLuShLyWHM7mlNPA4JTcdR2jq1OjgPbeCG4xEJEoXdTn_k5zvvcR3fTI5N4orybYitybqfVJ3TJg2ld1Wy_FhPxXNuO2VL3ZsZUFvvGx0Zfyth2zbPC8Js3xTsoVTWCVhbm47MqonHlPvn0NtAdWgEEXcg9INDXXCJjaTrb8zCU2g8lKqmFFrCa_iItpjv-2wOf7-scjt82u1XD73mQzquFxA-rTeckK2fV5t6ne-uHvFQkZbrQXftRb6hQYT4_Bn4vXX83gb8humjDXiHUW2HudB89y6grp0eTuTJRL55op-5dGQTC4zWOD-e3bvAhFFNNWXZu4NQVHUuLjGXr_sz72hmOxZZR1Ff6PISdYlLPNynTtVKo41jYyIG7WBsyOLGQUDmTxVYQAvg0QNgKL6nmjERgZ4059DRDmW52AzxpPjSm4HVUpRQCluEkgvreszzB_3-flXKehe1IQj98lh3DKBTaPlRfCLL8IcI1yEahQ876YcQkfy5Sjqq99iosNDXtLRNynK-sF5jGmK8uIw1YhRjvkc_sIgv9UptgikqmIDy92BCYga9Z8EkRVbtallsRT8stBqDqGGSFFtVabh5eOjib6qjNo6nvnpSoYXxw4P1usufvxutnO_lZVVswSOZbbp09eSIXZ0T4iTrmHE23vh5cCBC4XiqvdYXNyth-aEf5e_mZfEkMZ4c1o0tFdoESKo_OWIOBuSJ6YSpkYak_axYCzbQ-Ca0_OlovIFmN6ENn45mG2irTWi7T0dbJdIOXZ9_IP1KhE13L0IDdEZ3nPwy8WBRrxT5toyaw3VLKSgr-GQm7Rd77XhF6FT5VI1LiZ0Rv72kKzXmlKgI14er9DwP3SX6xvqCCV7kI9hSIMXocOu7hJ5IJMc3M-hKmwnH5YX2l00m6MCJKBweD4KvTvEk-OPLtP3zqeUdtqeNfPZe8MA1gyqJ0qgg0h7ifRx8Sju-e1U4fdLk_OmTOzS7B3k3QuzE9Xs_CJFvhEjPYksx58oKrf4ppaz8j7_nFG_cVKVHVl3Era9iRXfnnXa4qfAqvS5SCjbnjpso719_x8xy-HPYEWWob1EDBrCDHzNAn5tRqvvr75dRFWLs3g16UIo5dI7ffhSfqqHdnX_TG-Rm8jY2_LB7Wk-tViMMnNp4QxjrU7_Wd1PoWGbjBZZDmHNml6a-l1YKNtUK739Sr4NyjngxqHqo7kXsjeobNS_8BYhhN-QFftNYYO-NQjm_N6Jt-5-hn7A3qiingOXoLpzn28Lo__LCPbwZ1_a8wWsxn8f30D4yxewdU9M2bfxr6_8)

The link carries the whole source in its fragment. Change `F` and the whole villa scales with the
foot; change the `26` in `corner()` and all four stanze grow together.
