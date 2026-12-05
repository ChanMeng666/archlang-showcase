# Monticello: the Principal Floor

**Thomas Jefferson's house, drawn after sheet 3 of the HABS drawings of Monticello. The sheet
prints the size of every named room, and the table below sets each beside the drawn room; the
front of each wing is written once and mirrored.**

![Monticello, principal floor](plan.png)

Thomas Jefferson built Monticello on a hilltop outside Charlottesville, Virginia, and spent much of
his life rebuilding it: the house that stands is the enlarged, domed one he worked on from 1796
until 1809. Between 1989 and 1992 the Monticello Recording Project drew it for HABS, the National
Park Service's collection of drawings of American buildings, as HABS VA-241: 32 sheets, held by
the Library of Congress. Sheet 3 is the plan of the principal floor, and it prints the size of
every named room in feet and inches. As a work of the United States government it is in the
public domain, and this drawing follows it. The drawings are at the
[Library of Congress](https://www.loc.gov/item/va0059/).

## What the sheet says, and what the source does with it

The source keeps the sheet's feet through one constant, and writes every line as a distance in
feet either side of the axis through the hall and the parlour:

```arch
let F  = 304.8
```

The table sets each printed size beside the area it makes and the net area `describe` reports
inside the drawn walls.

| Room | On the sheet | Printed size as an area | `describe` net area |
| --- | --- | --- | --- |
| Entrance Hall | 27'-11" x 23'-9" | 61.60 m² | 61.59 m² |
| Parlour | 27'-3" x 23'-8" | 59.91 m² | 56.06 m² (the angled bay cuts two corners) |
| North Octagon, Library | 14'-10" x 15'-3" | 21.02 m² | 19.54 m² each (angled corners) |
| North Square, South Square | 14'-10" x 15'-4" | 21.13 m² | 21.09 m² each |
| North Passage | 4'-5" x 27'-1" | 11.11 m² | 11.12 m² |
| South Passage | 4'-3" x 16'-5" | 6.48 m² | 6.48 m² |
| Library Annex | 10'-10" x 10'-1" | 10.15 m² | 10.14 m² |
| Tea Room | 15'-1" x 11'-2" | 15.65 m² | 14.51 m² (angled corners) |
| Dining Room | 18'-6" x 18'-0" | 30.94 m² | 31.51 m² (with the recess beside the hall) |
| Bedroom | 18'-7" x 13'-5" | 23.16 m² | 23.61 m² (with the recess beside the hall) |
| Piazza | 21'-11" x 12'-11" | 26.30 m² | 23.96 m² (angled corners) |
| Conservatory | 21'-7" x 12'-4" | 24.73 m² | 23.65 m² (drawn as the piazza's mirror, see below) |
| Study Cabinet | 18'-6" x 11'-1" | 19.05 m² | 23.24 m² (it takes in the angled bay beside it) |
| Stairs, closets, privy | not sized | | this drawing's reading |

The porticos are drawn 29'-9" and 29'-7" across and 18'-5" and 17'-7" deep, and each of the four
porches is drawn the size printed in it, from 7'-3" x 8'-10" to 7'-6" x 8'-7". The sheet's
strings round the outside read feet, inches and eighths. The windows on the entrance and garden
fronts stand where those strings place them and are as wide as they print, from 3'-2" to
4'-3 7/8"; the front door is 4'-8 1/4" and the garden door 5'-0 3/8".

The sheet does not size the stair halls, the closets or the privy. Where each room sits, the
walls (0.9 feet outside, 0.8 feet inside, 2 feet at the chimneys), the angled corners, the
columns, the steps and those unsized rooms are this drawing's reading, and the sheet's notes
table says so.

## One wing front, written once

The house is nearly symmetric about the axis through the hall and the parlour. The source writes
two functions, `xn(u)` and `xs(u)`, that turn a distance in feet from the axis into a position on
the north or the south side, so a wall on one side reads like its twin on the other. The front
part of each wing (the chimney wall between the square room and the octagon, the wall behind
them, and the octagon's angled corner by the piazza) is one component, placed twice:

```arch
place wing_front() as north_front at (AX, 0)
place wing_front() as south_front at (AX, 0) mirror x
```

The columns are one component, `pillar`: a `for` loop places four across each portico, and two
more stand by hand where the garden portico meets the parlour's bay.

## Liberties

This is an illustration drawn after a published sheet, not a record of the building.

- The outer walls of the south half are drawn as the mirror of the north half. The conservatory
  comes out 21'-11" x 12'-8", and the study cabinet takes in the angled bay beside it.
- The stairs' flights, the fireplaces, the closets' shelves and Jefferson's bed in its alcove
  are not drawn. The alcove is an opening between the bedroom and the study cabinet.
- The privy is a narrow room behind the library annex, drawn without its seat, and classed as a
  utility room.
- The sheet puts the entrance front at the top, as here, so north is to the left.

## By the numbers

Under `@chanmeng666/archlang` 1.71.0: 20 rooms, 458.13 m² to wall centrelines and 400.20 m² net;
25 doors, 18 windows and one opening (the bed alcove); 10 columns; 149.04 m² of porticos, steps
and porches. The house is 33.10 m across, from the piazza's outer face to the conservatory's. An
A2 portrait sheet at 1:100, with the room schedule, a legend and the notes.

`validate --strict` and `lint` are both clean ([lint.txt](lint.txt), [lint.json](lint.json)). The
lint coverage line lists what it did not check: no main entrance can be named for the circulation
and privacy walks, and there is no site.

The 3D preview beside the plan comes from the same file. The dome is not modelled.

## Reproduce it

```bash
npm install
npm run render monticello       # plan.svg + plan.png
npm run overlay monticello      # plan-annotated.svg + .png
npx -y @chanmeng666/archlang validate plans/monticello/plan.arch --strict --json
npx -y @chanmeng666/archlang lint     plans/monticello/plan.arch --json > plans/monticello/lint.json
npx -y @chanmeng666/archlang describe plans/monticello/plan.arch --json > plans/monticello/describe.json
```

## Open it in the playground

[Edit this plan live](https://playground.archlang.uk/#z=tVttb-M4kv7uX1FwPtjetjXWi98y6APcSbrTt7PpoJO-THaxCBSZjrUtS15Rzssc5r8fqkhKpCg7ce4uwAzcJbKqWKx6WCSLR_C3LC3iiCVJ1odixWCTx2kUb8IElkmW5Q6c5uFTCuGyYDmczz9dwX_NB17g9oGvGCvAh2wJvic7J2GK_y5WrHVUZ9WHBbFaZjk1riTDdxZl-SJOH-Ayz_7FogK67mw6G7izmdeDMF3AiiULuH-RnH-L7_Mwf0FRJ1n6kDPOHbheMalTzKWop7hYkSyWFnmYRgyWeZYWUGRELbJNH0LeOoIVy9mvkGZ5scLe8nvCloXTOmodwefv3_4G1-dncHV-dnYtZcV_MIgLGmbBIU6BhdEK8ixb92GJeqDicRqtGO9DnPJ4wYjtU5gk_Jj4Apwpzc7DJAEA8Cadgeu24Rk8vzOYtZEGl2GeZNscyj9s5atG0zaxuiD1v0VF-JCl2MgNOgN3iK3cETXHP2W78q_eSuN19e9tmLOGVoHgdZVt97fSeF2GnIcPolnQGYzagNrjYHVetVY-tXLH2J54XbMQvmfZutJ-JDg8g-t2Bp45xnmasmdqNSz1wl-C12mcostV7NxpZzAWvKadwVDw-sQWuS6Qvk1EK7_U6zIO__gjrBqB56ppdD3xC8dYbBcvcBLexykrahLdUq_SJS6zvIijjFpJe81KlzjJUs7yx7DI5GSiRKmXV9r-S5gvWFpyAnAnqhXymkj3ynL0Urg4A-VXUzJYHy5ukBRoJOJ72N8V8R1JJpN2H-CK-I5LEoXDt6WIy6cMlvHDNsfAyVJGIbliFFodDgu2KVawyJ5SolLMC_zJihXLIS44PMWLYgVhlGecQ1w4cPbI8pfWEfGAe5ZkTxVMULhnXIQ0V6FKbDBU-8CeI7Yp4AlhAkL47euns-_Xt8DDFy5kPsWcCaS4Pv96Baff5zdfL750ruD72fz068UXB26ob4kQwOOC9ys46ECxiqOfKeOcSXomAjlMIMrylOUcLa_MsxETyjsQZcl2nXICG16wDe_TT7JMEcY5rBBYkBQlGWcFr4wGi4xxSLOCBo7sMY5zFi4gWy61dgS80lxx-uDAt5TBMssIav1h4ExhvVbjP4Pf5rffflxLm0MSixl8yuOiYCmEHEJYxLwgH98iNBJc9oHFNH9kfbGKQPhMc59n24eVHH45HlpxBDAew3Pa3fYgEy4hgBz59OGZax84goyAb7ESbMK84NWShabFEcopiFbxOmUvcM-KJ8aIRZwDF3iH08hLRezZImNmKbKNsvUmSxnKS8KILaB4iiMmZHAWZekC1nGeZzlbCCsKD_t6diV0zba4-pKjKMPQSNAWS5IjHDkUkyt4qZbCGNiyDzyTAzXQI8rWjKOQGmpN2-XwTOQqwp8UJ2KK0oeELeA-RDuhzVtHFHHXIpt4fKkCjaY-DfM8e1KBuIqlhERidoiYjb6IizfqhHHIWSg5kk_zDiyT-GGlQmgZ54wsq-ZNeHoH3Td5ZLjC40D-ky2XLOdZ2uFwz3BtJuZhEmWPjMyIsUCq_iqGJr7EOM2QbRitF5oztI7K5aHRUE6LMqL2K0lWG_67BbBNUZn1ugWwCTcsh7lHYZ6HcdEC4FGYMHCP3eGwBXJSMUGhTyu22CbSJVsACXtg6YKaFYxD-505nJ3BvTVn6zemaG1of86zdQUsx-KnnUgRcKThmi1kPkXaSMyrgl8sWyYclZ5W4lIb2t9fxbRjie6HILT0_DLgyfUOheM-PK3iaLULlVH7ayPeO9zAgzdHvwMXyruPjYgRIdWHZVwUAvuUxlaQOO0WQBhF13GRMN2vO9x2FsvflLtJJqeMRzm05_AYJ0kI4T1Gu-sOZfJMa7cDc2lStlAOAAkLF-gnMk0vk3syrUR6XDiqgdCXsoNcNNDyuOprAIYxzpFFqHBZynTgDB2DlqZVliw4LRViJRjEfKVWg0LgEa4tfQhhI9JZoYj8eB9GP-nHQuSfFXywUPxDqklT11cTUTbjhDCRguKsWg768K8sRkPdvyjAUvMGc9iIFJU0gcjAf_TEMrVg6QKdErdOIfA1Wo4CDfWn6BD-7rRbLcBOaxrvGtpHo_tg7I-JfgSDwWAgjJFlMj2jxTws8T5lnFod_EcIV8BngI8iyiVh_jt8hFHgzOAv-NH4O9K8YqlASMQRWzwwI1wGLOSFGLTkLLKLjyhhAFtkrz7w8sMH48PLS_cRPzw26lJPXkuNKPnoaPvVMGLCnnORy2rYqXIoXnUX4ysTqiIjkIAI-TGyuCP1-3EOH8H1HG9UWQejpCNmSIZIh5PLc9XpFDv5jq-ZtEQSIUra0fLtyokVrxP4CN7UmY0rXvV8i9xNS7fEjhoTNpFtKVZXl8hr5gRByYqlCzNVMkLRSjg6HJ4YL2gMiusnoeBIG6w-RARHEV2qwzX6o--40qRaotBoDxXvqjsOIhg6riZPG4UA8nIUEuZEUCsOc8HB92wFjNGWKugwoJh8QyYjZ6zNizR3h9eNV65FlPdJBjeSgVcxUEPVOBCMNfb_O0ax70w1zxTD1Hrrijcy-St8xKEMIHDGY0X0FNF3Jr4i-ki8IaLnKWKgiIHjjhRxhIo545mcIEq-tfUEs8rwhYL11IjvYysKyxhV4Xg7hI8wdALD2ZqwQDbH6B1LTzOjt2yuufKtS5q76p-eiP0AGiyMLodd-_K4bRck3qLd3LHj-srZylReuks11dqGSfVGA3tDZ6yrIHy7bDK6wDYjZ-qVlCtBGaspuUWP9ybOZGwpYTi8aj6mFaMMaZwE2ga-GbVuJ8jBc4Y7ONRi-naKzUeO573d0oRDhqUvBZPAtcO6aTOsus0wDv1ydbx10ceCiTMrreeiXwQzEWqG0z2IcyPd5RAORxOBsXAk02XL_TGbzItyDj-jnwaluUT-gxFLVmvJZme_X5P7z7QF9OuFoE2JZqYUVf57TOdDlMAsIMfJe1dGgSkFxWi8-Ih7xgTYc8HymI6qZdZPWq5DJIcJ3Odx9JP2bQDdZ979cd7r46J_e97rQfc53UMYKsJf64RvkuD2epKxRvRUq7_vIkwV4WYXYaYzDpS0Uv71bopbH4VN-aQzH0niZ2rFGwhaN5MgOXNTemXpmpbcGgk3BmwSpoqgGa1ibZqW143PjSkSBHMSuTHNxJicswXwZz0vVrhBWY7Yg5Izq8Oifnlkpq5MRA4QasdFYPrwEXxN5fpYMnnGXfE6TrcctsdVHh7TbmXYrx2YmXcfoB1doYZ3pHS3Jx2fQgaP0OIipoREhYpHWW89WKA7hAEmfn-Bz5rR6kS_14M_9_NHcNjB3TMZCeL5QdybAl0y-lYx8kruns0d_5NZsW62kAtTCwJOQHf-ex-GvZ3NKXm1mqtN_nPNp0SKcVwtCxKb34mKBi4iz7u00WBDZzLaMeN7kfBSWssQwQ8WYaEv3y0CDbJjFM3TXtfXBkGLffMIdrDndfZ1JLQMpOa0SYjrTKZvmAlLkjBTC0TuIyXBJkteMJFrmMXXbG6JS8J7lkDbuO9sw5YzkbK-aLLLATaJb1S9eUExlxxrUTKXLqWgvGqVqiXxY5w-oGEWWZajciIUF9n2PmFlRCoziGunwBlPpbfSxImMgmNoi0OolUjNFcsiK-e0ge9lyVdjaTiCxrlKATXmMplr4P254u0MfXePyoqxiTdi3Xh6f961B2_SO3li9fYFAKf0sqeBv06Y1GIpvcMNx12Rbd4pIah7UdAs4T4r3ilhdFEXQRRThti0vGMcKo8a14WMLRkFC3cK2A2bVhrqa1NhqGDPDUqU27EdOLcH5qyRGSmjKag6vzokkUGmp3W4OzVhW0M0tSM2EM1K_092EUpf9uoEa3Og56cS0Yy6EBPXKg3TO7lLN1S0NLL2MOd1jXSdDQVEmYiUX-2qNQXofsSQbwWzJe68Hox6dEr5V8hYCo7iPNomIU6zIVwePjSLb4x0Oy7t2DUMIGtbXlFEXAs167EDD6zg3R8EkyZklJqekHSpIi-yPHxg-sosEVlXztqOWj5pee1ejG5GCgtL9E2vWrpJu732xfMZQ3vLKK9LNveWr2-kpXaqdGlXBCq0a0p6LIi2MKcZhHbs4XXXkNppxVBSQaFPmfpg2qBp4PmO55bZg1_LTFI9dSiDawcrd-iMKk5OPcup8RIwtYOV7zmTkpXnTPbykgOscbp8ZXxlWqInR-oUXufkKbcPdrBR2Yc5PMSqOqehHu27WGGaYbASSFLj5Y-12LNYVUvgq0opJwqGzXNnLOEat4LVDaUAY6q7wZ5UtLr80bmMhlqcvs5ETpmZzoqbov-fdJa_K93k9TWHd39c6cvSn7aIA_NNTcToypJBJFMInajfPR0o48oEfZ1SzzeVCLopf6eUuZIy1wimEHmHdKCEeX0Yc23BMAXcs8X_Yr7HdQG2megO7dDEvKYyEfw6QV_0alMjaqKak_LReM8Zzaf6wD7pC5Mp5Z1ZOa8viHxfVq6uiKolt-k81zrxtc6EvbpLnOwiaOmALJCSi222XMaRnmlxOx_n9fSb1xP0JtF6xqzyYa1se2c-zq18nNfT7_1RHdQ1OCgj5w0Z-atg2ABdNr4ZRnhLTs7tnPwNmGlDnBXdb8u5xY29Idu2-k5UmluqzC0fFHXyuzxR1HA2y29EWQu0bFOohB1ZS7nbIk7iQj8GNGqUDPnWaK0ItGLUutkxL82abogsUNRhU82dpuNeJ1IVXI0-ZCFiM0TacNaMeA3HrrJMdXe0U1GZoZylizWlhy0jzfdy9tWdfb13bQ3ZMEuJKVrlrenMRqrI9T2M25gGy3sILV3kjXsY_tY9TI1Xwx6Gv3kPY_CqZlJnVW4YGrcevHHrwRuyfI0TYdouVrWtB2_aemgQsNPuVW6pcVMFHDorf6QF_Nt2MXvZzPdpQ2movnVA1KqPTcaC5zV7QZVtaoxq1VeqwBwxX5akF4a7a1utscm8rEMzdDpwXyXToToXGbL-7I1sCEpqTA7cnBmGqbZoT3G6yJ7eWTS6Z4t2JF_nlAVb-MgoXrOUkw8VWFfC5f0sFrzKcl56ZcRk2fWLKF-Hrqhtoy7Emp7TiHJM8RaQOjN8vbDivWNVyFd7oejTWzZsib_A_WXaVu8t6M6FWKPB-loDrXlQNpeVwfgNH9TBRLWkf_nY0nx306oVlC2omFsUqcccu01JwK9KdVUrpCneVXVQPV2_bnniclT7iF0klPXUMHwxjK5R79xrfCVUViC1RHEtKjzqDIbg_zJti3cjyndUD9r-q5J9Lc-o1VLJoiaB1kfGi4EOp7nF91CyZOkGC9Z8xx1PZB2TEFoevUwctUBWgXxzocWA1cUbOlOri--4k0ktemo9Ebid2ft6NqrpO659pWl2pdroiaMVQ-g3or5XD3ir94c9vV1vv3DTvO6b7es7Ez2VOMTAQSVO7-oNp2-w8MTW1He8Sf0G1lJ46sxk1_HQmXhvGiZ_cy-sM4oROIaO46saH0O-SpvdiTOCD4Db_Xgnu7oaB3XWy6WybYHhftz8DGgpagXEE9ZDkf_a4Kg_jhSPQQXey3e3KFE-mxXPU_rqbS5-kU9rF4xtfiXeVNgl3k6U75xolVDPavoQPoRxyouquFw8ocMHdBJULs9EbftkBL-AqoS9_CKIo6lG_Dw_wbY_zmFApcSYUmwLWoY3uB3BxEItM3fqLY1-3XB5JuZn4HrCS3DSdhOH4jeK7ckaJlVIJ2kvL92Roy5S9tCGvUr-0C4Vka-X200DEotP83C-SHHqosZ1Hd-v0UbOVCLsOHCCkRyfRdXGZnPhdVEVYTJ2RuriqE6TwzSfaJuDfJT5YDlt9KRMBWM1NRPKzcjBugihl2cIJL3nbiDrgXqNbKXxTKY1LTWmXyTTWZ3jgkU_6agAff0uZdXJPnwQVe0fYOpMFV560kHFelFpjk2kCKTTz_KoAFm3d8usEOqmUeZUUpuF-f4hwniVmasBNo0s8DRho2kpLPAOElbB540prGFImpRG85WQJ58p9sEjzKKjVejKfKZ3LDA1rJ4cmemp8Z5NpX-i7OhI7yVSQnpKhpWt6yxn5Ssy2lXJp2QSwE7weZEnB2HUnm7whWDejZ77EL28Wn16coqoWJ0Pb7JoxWQngG70DB9Em0CwC_OIqAODmoeLeCuZBWWbD7vbEH9V_Enj-QEf4R8D13eCPgwQSPog_o-kf9YW3EBqKMdKCdHJj3_E_yxTooE7dFQl9O5Wk8AJqBHVoIpmCH6-I89axiPHowbqI7c_VmtvuRH6v9x31V-0rbItZ8bDhre9-FmKF6zYhp7UxQW9hWvBnic0qsLZeLdhpPvoj4t4LRMeI-gGeCk8-A-Rzdhf8MAJT4qHdQ5jWtmwo0bAIP5cBXHZF99V0gNb6RDyfbX23LZNH-gt7939C7TnebT6LUwf2jTtf7b-Bw)

The link carries the whole source in its fragment. Every line is a distance in feet from the
axis, so moving one wall is one number.
