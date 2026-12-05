# Villa La Rotonda: the Piano Nobile

**Palladio's villa, drawn after the plan he published in *I quattro libri dell'architettura*.
The room sizes the plate prints are drawn as printed; the source writes one corner and places it
four times.**

![Villa La Rotonda, piano nobile](plan.png)

Andrea Palladio began the Villa Almerico Capra outside Vicenza in 1567: a square block with a
round, domed hall at the centre and a columned loggia on each of its four faces. It has been
called La Rotonda ever since. Palladio published its plan and elevation in the second of his four
books on architecture (Venice, 1570, Book II, page 19). That woodcut is in the public domain, and
this drawing follows it.

## What the plate says, and what the source does with it

The plate prints most of the rooms' sizes in Vicentine feet. The source keeps them in feet,
through one constant:

```arch
let F = 357               # one Vicentine foot, in mm
```

| Room | On the plate | In the source | `describe` net area |
| --- | --- | --- | --- |
| Loggia | 12 x 30 | a `patio` between two side walls, 30 feet clear | 53.53 m² (an `outdoor`, not a room; it runs out to the top step) |
| Stanza (the large rooms) | 15 x 26 | `15 * F` by `26 * F` clear | 49.71 m² |
| Camerino (the small rooms) | 11 x 15 | `11 * F` by `15 * F` clear | 21.03 m² |
| Andito, east and west | 6 wide | `6 * F` clear | 11.73 m² |
| Sala (the round hall) | 30 across | a `room circle`, 30 feet across inside | 90.05 m² |
| Andito, north and south | not printed | 8 1/2 feet clear, this drawing's reading | 16.72 m² |
| Scala (the service stairs) | not printed | what each corner leaves, this drawing's reading | 4.17 m² |

The plate prints no wall thicknesses. The drawing uses 1 1/2 feet outside and 1 1/4 feet inside,
which is what makes the plate's rooms add up to a facade 66 feet (23.56 m) wide. The north and
south anditi then come out 8 1/2 feet wide, a width the plate does not print, and the service
stairs take what each corner leaves. The depth of the steps is not printed either: they are drawn
as deep as the loggia. These are this drawing's reading, and the sheet's notes table lists them:
the wall thicknesses, the north and south anditi, the service stairs and the depth of the steps.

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

[Edit this plan live](https://playground.archlang.uk/#z=rVr_Txu5Ev89f8Uo0RNJs-SygcCVqk_iUU5Fanunwh1FVdVzdp3ED8fO2Q6BPvV_f5qxvesNoYXr8Qub3fHH4_F8tzvwh5CSwbFccCMKDSdsaVgGBZOSl9B-w-C9dlqVrH0Ex6o0nMFvTEpWCp3BhM9WCvLxweEALuYcloIpDUpPhORZqwOlYWsFbOq4AYffJVPVcFiuJlLYOS9BKDiDv1bMOaNBiokRUHIpd5gp5sJx51aGQTcfHw57GfxH62s4O0P8JZtxyJ8PWp1WhxgwWi_Aii_cxvkch6URytkMZ_lDFFw5oThMOXfQXQpeil4WGbWelpdHhAgg9WwmGCR_-QhuYW9IX61j6guDrmRmxnv0dQy3MDqgrwVDkSoNXbtgUvYA8hxuIR_TV6ZK4TR05_4T_h3AWpQ8A86sw--w5tb5iZhk0EXWjZ8H9obACqOtrZaerhWUhjWTEtxcFNeKW8st7ZDlwAyHHPKfRl4EeuWsKDnNh6_3_Wuh8C3KeD0XxRyEhfWcOViw61S2O5ZEboGVJayW4DQwmLKClRwODjwULgon15ZnNA2Opj1qdcAh6FRLqdcwNXqBHxcZMenmwtLGCDXDeTgrhZploLRLGTiiH0obNyd0q1f-STjR6kChFxwXCT_Xa_ZijqxM9cqA5eZGFBy3VBgLUyGlXzBSFNoobixIzm74AH5VvNVJVUlrB4FXUqK98SEsFkErX5_C-dXbt6cX76-8kUykLq6R3t4tFtwZUQCbIIcTjYzfcuvXiHztTrUs_QpJyYK0zUq1OsCkVrOtq5-yAlFI0Kh7YZgVDrSi1w0d8_QDONegaW1-wbTpRjjHFWhVoMgs_Om_dXt_egkuJSt46YXoxIJbmNyB4VPJCye0ioZEZBDHIpBaA3PQHWYw7D1EwonkHEkAYCGM0QZuH6C2FeB5Qn33EHWFTdRGOzSf_OdhZVC0pKU2ThSaW1JJUeKWF0xmYDX8GT52e3-iqLZLAnGFVgO4RG0SqPOSTx0E1XJ6CZLfcIkItF9zLmVWK6ZX5LCX6AZQ6MJZ_3WB2229pr05-8_p-4uz03OvZtbxpee60suS8yX-J3Xyno3QUCUM5zCVYjZ3qCclR-ajC5jwgq1QYIEC9c8G9UNW6MEGM99uUA0-GPp647hBB7AyCvQU1kKVaGNCJSaXOPGZuPGOZ_GC3k5WQpbeMyC2XQrDpHdy6CpkqwM3FNlQriujeAn7Yyj5zHBu0QqQ8bmQ8oV3NHZObi9asUUOeRYsa7UctCh2tX20rKPiEfxGMe8dxbw2_K8FsFKIvVi0AJZsyQ0c56RHhgnXArAFkxzyo3w4bEE1AX2Y83Ilg5G3ACSfcVUSkeMW2q-ScHovFj89gMJygMGzDe03pAxZCGhZFbo2YlEMWuRoSBfrXXW1W39M6H2BnuZBz9mG9jvtYjCOPosgvdfBYIAamsYI7yY3w172jfAA3Too9IKJbahtiBElX7o5qqmLljVotwBYUVwIJ_l9vciauVDYtLhbO9YvJmC84rYw0D4OWhcixMHBvXRltDc4gEUPmDfRtcClgNErVQImEpgWEKXPDXBXUBV94kCLYap2YlBouVqgZQRnQHjeb2gFnBW05MrZhCjxCz7jbBQQyX3EyB2ALOYBjtKxyNkAThEumPVcyxLdQB3TMlxTFao8q83NGLRbLYAOnPOlYCDU9RGp0Jzfwg2TK45eSi-C9q3nWnJYMsmd44MWkOPgns92ZzzZP9g7CHi7u7u7wd1qlyQofit2_-4fma-DXzBZe0l63fzrEPfNJILshPwGDj33Qw8O4JmHqYe6mEZkmNpwvzUo9PpXADkJ8-_dB6k1I_Opx5rd2TDs9MMFDssH441xHeC3jhuhDVlaID97F8hHG_QdQAveJH_1_ve3D5DHMLdj0wHv_SpyT973AD_BKAwozWqxExcjheJHdbgUdtMofGrrN98HSqa--H8ljJLUOCjxDVtJB13KmiS_oXAeXZJli-CXepQS8Btu7iLnndq1UZrrmJRHMEKh3kZPB-80WKcNv4M5p9haJ11HWz2S4QQdAl6MlzEcegWWQjkomMI0csGZXaH1x6DrQ64PemRxbMaEspgakqlYzJCZlF3P0BEcHhyOB-NeLTHvPY_SlLqQnJlNN5tBKAEaUWQQNvX1O3gJPwcNw83skx7hE040Z3La9N3C6QzYrSD3Qn6-3vGIeYkWsxWxgZlEM1rV5ZyTgwzvgvZZWJAebFOxuIpXuAr7l3Hd9_AM3sMurusZvH7XiwSX9wgukeCSBIrpPiUNALfortHwfoJRBieEhP_79P8cduNHor67T30ZqC83qb9ueDrKMb37NKQzIR2qV_cUvxddxhBeJnPSqxxebrBCju3s1SnS5vgFcyDaS1G-JL5qB1NFcRq_YPiaSZgYUVwHmXVPhxmcDnvQPc3Th7wXPuU9KKS2fEMKuHQfi7JGifND_r4Dxys314aXMckm1d0lZYuzCeW7IIXWphSKOW5RlQq9WGrFlauLFL9CFNiHt4kv7sPoIDykyh19J2VwO9ab3Jo8zqYRoXbz8LWa46o5R-VqvzWHz6UaMB9OHg0Tk8yU2ZodxPFaDQ__3QOqOTratPMdG4RA89BEUe_Wnz3JZwVLZpwgD19rH_K-qX3Q_fA2KBw-IKev3vXg63bc9RNwUW2vTnrQJcxL_2MTN3Se4Km4bwO_-LCJWfWrniCDk4h5Evls-X25wPDiVZkqtCImz-hIM5-IhWrCZ-w6_TnYYA0HbWWLEoGtngGaG4McNCRqWClWFt4TcWCbUk_0Q1G62CGIHgZLG8Qkp9WDW-hexWfJJlxC-5yGtQFgZbH65yUCNpArGUdklF5APkmQ8Rk_BeSTMKztkfV0KijDS1guMNlZank30yrdmLfJw3eFAc8grzczLguhw8yFMMVKUgpU7zSHUmtTtZfQt4bs2ef_MRfL4HlsLtYVAxUVR3HznY41aEAPW-F0UpNWQqyUZpBWVlxNhWQl90qErKGAytpmtILE4pmD5-SkUPrYGnRz8NmyxaoSE9jI1AagUFjLRMBUab4PGNewAVktLeVx_UOQXjMil6kCjvYHh-MAe_U2wI6C794GnOx4Iys9otZvdLdUmoa6MUa9jeSz7vdQ1a0oAAwq53_-AV5iJKnCRv3lCl4ir1u-YJo1QtbpFfHlbRlKYZBBv77zy8pBhGYWtQE_ZIjdh_PLYI_nl5ikBwGFARI3RM2SESnx-WXVxNrfNgOhJ4PyKH0cmrqhpCxhR8DQkVQ5etXiEA7snBlufdUe4rIgWU-F4b7jOeFuzTmVCAHarXWMg0KVeh1aZnGPcT5MiHCZJbfXsMIVpR1DP8xv1nRllHBYXdRT0mrz8SBq1uF4mMWMIK58PBzejodDdASJZdVopV5NJP-cLtzTDSbaOb1AD4hlyiivpjn9Bhquw_9FtLjcAfViI9pebQyez_3h8PbQ89mwrhq7mKOeeWxs0IQ9zWqw0Wgclr0_Ht7uj4ex1_z8W7gTra8xHZ5u4bkpg_0NESSApE_f6bx_t-9edd2_23OvOu7f7bcn3fZmZfKYbvfjc_RWHR_rBC-GyFhgUQ4Xq6zGj3vhMn1ZhcwQJY9pghAmqReXxsp7jNiUkTB33ku4Sn8gRcJIv_HyBxlZ14xgPuILyF78set_xFwhvmgkEHHIDzLCE0byZG7_ox8Z6TfmrCSScvdURjp0zE3qxkFxCQv-5Qv2vkvAAjn0c_F0eyax9ShBrhYcSgFWLw0ejEvh6oymxBNHNtE3lIFUCRrC47zSG8JJBif3WT2vU615KFNic4LasSFNwraETdLppEOBEimYMQKPrKBgFvvnS66Emg2SUptM6YF6Z2tS_VSz-HpvMvu0yZ6i-vcn215xfWOyx6v3_cn4U8X4eBXGycL24XzowbSCuHvMwXj4r5DZHIZMpUFua3L7CPJ1Tb5ukocwszmA1wP49gFNB1-fp_7tTsu3Wy6-A4CtTDiOKUsempT-_FOV2BFe0xlnSI9EPPSkrl9Gtua7rPElLAU3eLw7uaM2oSnmL8CKWzjTShThJMXCKO00e7tciLKUHCbsjubE45bQdBynrVOrg_PQBq45HsEgU9jt9OedvrMf5_HN6tiErjjfgdiarPtJ1SF10lB6UyXLD_VUvOR2UrHUvZkhtfW-0ZHxN0B2bPM8Ioz2TcE-7somAxtz06lbNfCEcv8c-lu4Do0gkg6EfnCoCy6wkXT1jVF4BI-HXtWQQkt4CR_RFvMDn83h8_Mqt8Nfe4PqR7_5I6XrB4RPmw0nFOvn9bZe55vLBzxU5OVq2Nt4kW9pECE-fwJ-fxO_vwW_YfpoA95hVMthLjTfvQuoa6f7A3kykG8f6EeuHNnEEqM1jo8XF1wQwrjmmrLsvWEoqrrnF5jL1_0Zf8rdjkXWcdQXQZESu8Ql3mygTtVao41jYyIG7WBsKOLGQUDmTxVYQAvg0QNgKL6jmjHZAj1tjqGjI8pysRniWfGlNwOrpSihFLYIJRfW9ZjnDweDg6qU9S5qSxD65aHuGEC30PKj-ESW4Q8RrkI0Ch920w8hIvlzlZSq_xBVmOhrWtomZTlfWq8xjW08v4g1YtzGfJ8esIgv9VptgykqmIDy92BCYgb9J8EkRVbtallsRd8vtBpE1DBJiq2qNNxOHrr42-qorfTUV08qtEA_Otysu_z5vtHK-V5eVsUWPJLZoRtnj47Y1TkhDrKOGWfj_ZB7ByIUjmfaa31xvRaWH3kqf_ckiyeJ8eSwbmyp0CZAVv3JEXMwJE9MJ0yNNCTtZ8VasIHGt6Hlj0fjDTS7DW30eDTbQFtvQ9t7PNo62e3Q9fkH0q9ks-luR2iAzumCl58mHizqtSLfllFzuG4pBWUFn8yk_WKvHS8InSqfqnEpsTPil5d0pSacEhXhBnCZnuehu0TfWF9gwVuMBFsK5Bgdbn2R0jOJ7PhmBt3nM-EcvtD-MssUHTgxheTxIPjyDE-CPz5P2z-fWt5he97IZ-8HD1wLqNpRogpb2ke8j8NPacd3vwqnjxqcP35wl0b3Ie9FiN04f_8HIfKtEOlZbCkWXFmh1T-llJX_8feo4o2eqvTIqkvP1W2uyt3F22Hkb16k11FKwRbccRP3-9ffMbMc_RxWRBnqa9SAIezixwzQ52aU6v76-0VUhRi794IelGIB3ZPXH8WnirS3-296g9JM3saGH3ZP66HVbISBQxtvCGNz6Nf67gsdy2y9IHNUb0x9Ba8UbKYV3n-ldgelHfHuUfWjuhqxP64v7TzzdyBGvZAa-HVjjb0_DhX9_phW7h9DS2F_XDFPMcvRdTsvuqXR_-WFu3_5ru3FgzdvPk_uoH1sivkbpmZtWvvX1v8B)

The link carries the whole source in its fragment. Change `F` and the whole villa scales with the
foot; change the `26` in `corner()` and all four stanze grow together.
