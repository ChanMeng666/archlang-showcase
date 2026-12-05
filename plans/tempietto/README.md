# The Tempietto, San Pietro in Montorio

**Bramante's small round temple in Rome, drawn after the woodcut Palladio published in *I quattro
libri dell'architettura*. The two sizes the plate prints are drawn as printed; one piece of wall is
written once and placed six times.**

![The Tempietto, plan](plan.png)

Donato Bramante built the Tempietto in the courtyard of San Pietro in Montorio, on the Janiculum
in Rome, begun around 1502: a round cella ringed by sixteen Doric columns
on three circles of steps. Palladio printed its plan and elevation in the fourth of his books on
architecture (Venice, 1570, Book IV, chapter XVII, page 65), the book of ancient temples. He says
why it is there: Bramante had brought good architecture back to light after it had been hidden
since the ancients, so his work deserved a place among theirs. That woodcut is in the public
domain, and this drawing follows it. The 1570 edition is on the
[Internet Archive](https://archive.org/details/HArteR07T25/page/n274); the plate was checked
against Isaac Ware's English edition of 1738, plate XLIV.

## What the plate says, and what the source does with it

Book IV gives its temples in Vicentine feet of twelve inches. The source keeps them in feet,
through one constant:

```arch
let F    = 357              # one Vicentine foot, in mm
```

| Part | On the plate | In the source | `describe` |
| --- | --- | --- | --- |
| Cella, across inside | 12 1/2 feet | `RI = 12.5 * F / 2`, face to face | 19.04 m² net, niches included (21.44 m² to the wall's centreline) |
| Niche on the axis | 4 feet 1 inch wide | `A = 49 * F / 24`, half its width | part of the cella |
| Wall | not printed | 1 1/2 feet, this drawing's reading | |
| Niches on the diagonals | not printed | 2 1/2 feet wide, this drawing's reading | part of the cella |
| Ring of columns | not printed | sixteen columns 1 1/4 feet thick on a circle 22 1/2 feet across, this drawing's reading | |
| Steps | not printed | circles 24, 26 and 28 feet across, this drawing's reading | 54.28 m² of paving (`outdoor`, not a room) |
| Door | drawn about 2 feet wide | 2 1/2 feet, wider than the plate | |

The plate also prints a few smaller figures beside the wall and the columns: 1 foot 10 inches on
two of the piers, 8 1/2 inches twice, 20 1/2 inches by the niche on the right, and "2 m 3 1/2" by
a column. It does not mark what each one spans, so this drawing does not use them. Everything the
table calls a reading was scaled off the plate against the printed 12 1/2 feet, and the sheet's
notes table lists the readings.

## One piece of wall, placed six times

The temple is round, but `place` turns a component by quarter turns and reflections. The
wall between two niches is one arc, so the source writes the arc from the niche at the top to the
one at the upper right once, and places it six times:

```arch
place ring_piece() as top_r at (0, 0)
place ring_piece() as top_l at (0, 0) mirror x
place ring_piece() as right_t at (0, 0) rotate 90 mirror x
place ring_piece() as right_b at (0, 0) rotate 90
place ring_piece() as left_t at (0, 0) rotate 270
place ring_piece() as left_b at (0, 0) rotate 270 mirror x
```

The eighth piece, at the bottom, is written by hand because it carries the door. The three large
niches are one component turned three ways and the four small ones another turned four ways.

The columns stand every 22 1/2 degrees, starting 11 1/4 degrees off the axis. ArchLang has no sine
function, so the source holds one table of sines for every 5 5/8 degrees from 0 to 90 and finds
all sixteen columns from it with two `for` loops, one quarter at a time. The same table gives the
corners of the paving between the steps.

## Liberties

This is an illustration drawn after a published plate, not a record of the building.

- A wall's free end is drawn squared off, half its thickness on along the arc. Each piece of the
  ring is computed to stop short, so its squared end lands on the edge of the niche.
- The niches are drawn as half circles. The backs of the three large ones run out past the
  wall's outer face, where the plate draws pilasters; the pilasters, and two shallow niches in the
  outer face, are not drawn.
- The columns are round: each is a closed run of two arcs, a wall whose faces close into a solid
  disc.
- The step edges are rings of wall 40 mm thick with no hatch, and the paving between them is a
  64-sided polygon in two halves, because an outdoor surface has straight sides and no holes.
- The plate prints no north point, and neither does this sheet: it keeps the plate's orientation,
  door at the bottom.

## By the numbers

Under `@chanmeng666/archlang` 1.71.0: one room, the cella, 21.44 m² to the wall's centreline and
19.04 m² net; one door; 16 columns; 54.28 m² of paving on the steps. The whole is 10.04 m across
the bottom step. An A3 portrait sheet at 1:50, with the room schedule, a legend and the notes.

`validate --strict` and `lint` are both clean ([lint.txt](lint.txt), [lint.json](lint.json)). The
lint coverage line lists what it did not check: the enclosure test, which the many curved edges
put past its count of point tests.

The 3D preview beside the plan comes from the same file. Its walls stand at the default storey
height, and the dome is not modelled.

## Reproduce it

```bash
npm install
npm run render tempietto       # plan.svg + plan.png
npm run overlay tempietto      # plan-annotated.svg + .png
npx -y @chanmeng666/archlang validate plans/tempietto/plan.arch --strict --json
npx -y @chanmeng666/archlang lint     plans/tempietto/plan.arch --json > plans/tempietto/lint.json
npx -y @chanmeng666/archlang describe plans/tempietto/plan.arch --json > plans/tempietto/describe.json
```

## Open it in the playground

[Edit this plan live](https://playground.archlang.uk/#z=rTtrbxu3st_1KwY2LiwnK1UrS7blIheQGrcxbmz1OEaToghSapfS8nhFqiQV2bjof7-YIffBldYJzm2ABKudB4fzHnJzDA8Zhwe-3ghurQK1hA9Mwq-CW61ASLhV0iotVAT3as2v4K2SzCqYabZm0vIIFny1lcAWamshHg-GfeK4yZmMOseQaraTwJaWa7AZh51SabK1MJWp5gx-ZXnOUqFgs13kwmQ8xTVv4K8tsyhALhZaQMrz_ITpJBOWW7vVDLrx-GJwigvMlHqEm98iSDK2wVU-_XZzE8GGrTicj_vVCoZbEBbYWskVicJkIri0YPl6k3MTwVLpcl-QsbRzDAuttqvMwkqpFLwEid1qDguWPIJFCVeZ7XeOK1FgJb5yA_wr18-eOW7qN5FwaYXksOTcoqLtjudfEZZk3EBXyYSfRsBZktE7RFmqre4cw1rIreWmVK3lsNFCWhMhZ5sp47hekRxA20t4nrMIWKKVMSCkESkHgHgI8Q_DEkuKJOOgJAhrgD0JA-7PyEkZO0l2IuVui5zYkCVZngOTqVtM5du1NKhgJxgwWPIdmDXLc65hKVZbzQ3shM3QUdZMPwq5gl3GLO24cwxKcjAbJs0VxLBUykI8KJSjJNgdeSeuthFcmwgucScFht2JhEcwHNRfLp4Rv3NcbRPJNZosItmPhrCGMyQ5QmTmN4KKFoacF6VMFTcglYWtob2vnb2v0cI2QwyeGw7CgK2RnRjQnKVCriIwCct5CmrpN0AmZCsmpLHefs4whRkrFXfj8v1pRK_RKUrN0s4MdCtqspZH1SicWoIRT5ZzWdipc4zuhtsVOsk5DGvUzmG8Hzp8QBGcR5yWJreZ5twzMIVljOUb4j4cRTA8J-ThZZ3xqXPiVCkNXlcSGsL_WFMSIpBfSc401zDEoJdMa7WjlMKcTS8GA1ivIck507Bjz_BnLqT9E5h5JOEYvRSyD3PJ67GIflbKwVD2s_EFrNcRMOOCi8NXkeesp5VVMmWU2hxEoIU3ygir9LPziYd31_Dh99vb64f7391OiwxgQKutTCMwyqlKbXXCYaeFJQcnt044CkuqfxQydcreaoqsfucYppCo9UZJzFvCoCgJT4FZTJiaciwil2tw9HTHl7RADrXgdoe-UIsMA0zzmgyerxFPYMXaBZJWllmBXiNT0HyZ8wR_RrDJt8YlVJ2A-uoTPRoYJX6oZYfCdchLaMklqgSWWq1pdcsWOXf-KrlxGn1_M7u-f7i5_lDPfs4rNiJnxnJtishWW9TBkjk1hllqp8BkLM_VrtizkJ1jEPZHkFzYjFf-6FaqaabwDjB8LbzLk5MKTYXAgN5KXB02jALai9I53hMmgl3GNa95-GZrjU9rfjv7eR6kAqm0zWCjhLRoYMoRwoDJMGwyhjgSTY5b-REj5pGjmsuFTgwojRWPObtRCDIn7UJZq9b9Dvn2UdASRC0NwRH8bwdgK7FwrNcdgA3bcA3TM9gobTUTtgMu70F8NR7Qj4yn25yDVmptOgA5X3GZdgBzKzdw9LbWLDQahOj7m4J6S9Av2oE-NgNHcPQrqhMzsawUE-2X56uqhNYTc1hNo5YKul87XdZp5hqfaVCse86a1YFqV1VNrvYrQlEPWkpBAfY5nEpBt8j0ZTqu4xjHeoS0jWBtJvRGOi8crFHv0dlFkkGqqHxi1Xcl32b8mYp9RPHla2uKqmitDq42RPRvLfP7pX3OY9TkbZgxGLp7ZcFLW-aNspjtZ4dvpBQvtcsXRx0AliQPwuZ8L3ycPxeOfGKcxJ7kLTeJhqOpKw6hxzU6xu6oP4b1adMH0e1IpEyh-Dx1noPFOWd6xRv7YU_cbTvoIpSsMFLBVkqyHK0nbFZm8wKOhDYjV-_Dh7CxAGORt8DeghzObUv4dmuvZ3DOZbba4ZF6M5VjI-e7hm48qDbdP-p0AI7hA98IBkI-UpVWtSp9RXUk40_wleVbDgueKCxgJWfYsJxby_sdaoDX3FWfo-PxYnR-du4X6PV6Pb9ZVcpeJITef_6HmBfzEXo4Wli7fNQdRDA47cMd5XlhoPfcpyRp4Wdsyd9Qvgj-uKY57GYom1FCRsr7G6KMh_0xvIKf4QcYespyPyfoS9I7-dWhdNfduKx5WjCdE9P7G3gNsWfsmKIzVhFzRW1XnkPVwmJOSx6h6zvjkuNPxLFLLO_np4WcVR98UugqF5J7qgenlvs59OD-xr_88D83d_AGBv2zSrCKFY1t1A9SWHiaqWM0mhQ6GhU0GcuXPm4Eyx3R1YEMv6ejmWMZ94dNMYglK8Os4NnogfdVNCWGU3jttlhZ0u_lxNDuoqIW7anrfkYcZjUOHmKcsOYvbbvDUvnIGxsxcv9E0aNawmgMKV9pzg1588eyndkzE6w5970NT1dVa0viRpCoLdViCsCylJ64Klq4_rtpJdr9T_AKXaUHU3gF00Iz72aHUGbwCmanJOK0EG2J6YdjQipqi8HG2U1mkbOMIIlF8ii5odzC8vLEQCcnBiyTK-57MKf-snEvRy5jFea1TGl7Bd2P0wjeTYeupnY_ziJ4N8NfmvtmUFhYb40l0fAUQlin20I6fG8VLDGWpoDHFC8r7ZehCwyvjNfwAK_gAX6AkUf4OK0QutMCizT4y7DUrycij_hlWBpkWJEeoCjts0_6cVZbdba_qjPZ4VVnB1ctKUqTh6Qu2RqGaR673SBSrsjWXKaG7FWFFdmtsGeVGwvtXtddkpQ3hZ6jflUwGRXOeV13TtrzrB35_rpKrGWIuoonpKuY7lhpDOMfLoswdL4wQA-ZDK6Cfs6VYyU9mSvdkSOIqdcrNvUveAN_YAXqDyaXg_gCn-LJeDChd8PJYHg5xqezy-H55Rk-jS7iswnhjcfj8QXhnZ-NziYEvRhcxAOCXlycDWKCXp7FI4d3eRlPhjE-TYZnl5f0bjI-n4zc0-Xgwq02mYxjfIo_1-pyMCtXc1UYEcVkg4a1bhpGOv92u8FZhQ6C9ss5reRmkSRXyeNOGA5Vg-LyG_WblM1w7BUG_kx2f6IyqwEdM8EXErR7SsMSuGrInyzXQulamnmANcOXLIeFxgLp0MHljgH0fP7QCXQNhgDGQw8-zk4dlN59xMyOmeUUNEvF1mBUJDvi9HfH_cVk6PQjsD-u5tmii6rc3bWWVDAZiirdgO9OEcKdUnH8Qny_uVXy67bd4l6u_Y7vr_2G6y-KjU2bG6uEKQrrPyEP6fX-GqUKVH1_Da_xVd0kxbvIoVzPnMiVzLNQZhyZ8Zwl9BNm0GW_0GTuOsIX8fIKD9ZCa6XhqZWA_P2LrZHQoQ6HyeB7iReHiFtpcr48uN7w4hs0B5YZXtSELKlDz8NDEHz8glG_r8AWZP3inlqI8sO7Ksn2vLCS7ZBt29EXL4v3AuEBEePL76G07ZtzBbU2AuLYmZpySHTzFwZFmY5xKNU9l2td6vH52AHQ3kiEGYViVKRvdl9o4Pz-RLmXFMvfr_G3D9MyfF9AbGRODFV3GpG-KYZgLx2zMB78FzbrNoNivjJ0YSCkVW64aoyT_-8B8mCtei8eua_weLSG7aTeSlPoGbVqTmp9uYmqI9Ak36Y8varVN2pgGc5kketvaaC3qta7-564qA99uJ1GcDe98u0sk_VxyXdbtWEAV_C8y9663sbSksUxh_0RbmcR3M3caVTVypUDFDoPTIM1XfeMzY8Jj2X9IFDNqNVwT6pzjTseoSLEwnwawfxT0STdTmlILWeMovt7jS3bK7i_wcazO3SPBc2sQeObwJdo7qb788wtrnVbDj13swMoyPp2VqDMnbRzBM-_U9r5p5JtSTdHujmt7NwrfeP8eKPy55WS9eJ952v17bQWc_NP7uV8GhZwh3EIOi-hdYZ7xR9q5fcW6-1dUKXvUMu3zaiu0RQIUYnfC_FnjZVuvTR300M85x46_3Rwn-RKh_booucb-2vIWmy3dW-VPlp00dxboIJWqmqVPTW3StZcydkzatGi84WoRYsFtKnneYBxyE5NrbbJv-8F-17jdfSCpx3a8yFf_qnCy9mC53D0E8bWEZ6HGzyRyBslZMO1MPY55_9QGfHjZXCMG2Hu1BYLgZsSy1GzuKPANO2uaRVdnfn7R7opNGIl-zAlxv7ygYaNJFeGp-6qbElH7kwnJmqcuOAvpxwasfAn5mnjyF0lYi6_q1ykkAqT9MtjxPl7eAPD2mmnh7wNj-OKs8JP9PaPOII4gh79_VzAfnewngOWMCw-f-EZ66DfH_n2g85sGu8cl-QJ3sCHT3_89ZmS9Pw9vIJ__YHdxghegfhcR31G1N8bqPEIeiEuNUkbNA9dx1aae0uHFy2jDEA3eYLXhDSKIHn2-Tl5gl79pfdLelNivG7D8Mz_Dseamre6A_5_xlPrDvtQv0m4Co4Y6dg-V0ofPAmJqttgEi1VeN97ja0NMRDGH-oVn06QurGp1cJwDZlYZa4_MX4oRtfGrspfl0gFGbNJVvjkh4frX9GPhqPCJekirXq-LJ4L7yo86aw-uR4y-GhQWVu6ew_qsuOLQTXC4vp_iM_Uy5eZqP7S29O_cjjt8MZpAk4DK9c71r4rIOUZ-kKBfaXLS3_oXfSWjL4rgC7Dux-6XHMX2DhNuPsp4i5dijilM20G56Me3nmlReOBNzoGTawlph4jbHGK4R0jPKVAGb4smEy7LIJFcS6gtpbaeSdps6dZuCA8_-wyt_s5-HxaQsYBJK5BRgFkWIOcBZCzz6eN1YYBfFSjjAPIuAYZBJDzCjIJABfNxS4D8GVFdxEAJhUg1EVcU0ZDF3FzrVAjcU0loUbiswoS6iKuKyOEjJurhRqJSSV1SzWp69BDq9Yt1pS23gK377Vuuaam6tBDGq6bsGGY_cUPGLVO0XCIQC0H_CgQtOF_-2sf8t5AWQ3fD6AHYiYwUiPWDqx-IFLxJwuh7CB0HEDjBnQUQIfh6izcHQt3x0LNsFAzLNQtq2K7Bh0E0PNDq08ClIuQwWUAvAyBFwFwEgJDnaE37i_d0FxDdaHmqlgotBRAG0oLdYaReEDtIQ6prrBwADmvIO007Su2y9u-z3b9fEu7raZpNWirG3zLh9o9sN1z2z3-W_HSHm1tURq0G9UAREMKfm-1XtMpT3nk6C6E_PRwPgKD36NhZ4TtA_WCz_6bINcvulHFfwzhuhlsBvvlWWnVOtzPsXePXDuECYSZSqKWc-fvpXZf4b18alvx8jw8s9gxw6Y2_qYYL5D-BzLEBaNhxWj4fTIcJn1Jhmq8SMWaSyOU_Cfni9LL_OfzrR__XblvwuhWPuGuP6VvHvwXdvsDMzfuzLPeJ7tjWPdVWuPDJ79a9XUmKQf_vwV-pOa_fJPooqlYu2xIx3o-Wv3z6PNp77-7dUANEeNYLZf4PyMGdT7eIqVp4DXgKeHPyKoVVnHCL6voSzjXYG-0-jdP7N53cfj_SY4Igz7F-LJ4hqOpTrL3TK6OKOL_7vwf)

The link carries the whole source in its fragment. Change `F` and the whole temple scales with the
foot; change `RCOL` and the ring of columns moves out or in.
