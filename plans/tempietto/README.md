# The Tempietto, San Pietro in Montorio

**Bramante's small round temple in Rome, drawn after the woodcut Palladio published in *I quattro
libri dell'architettura*. The two sizes the plate prints are drawn as printed; one piece of wall is
written once and placed six times.**

![The Tempietto, plan](plan.png)

Donato Bramante built the Tempietto in the courtyard of San Pietro in Montorio, on the Janiculum
in Rome, begun around 1502: a round cella ringed by sixteen Doric columns
on three circles of steps. Palladio printed its plan and elevation in the fourth of his books on
architecture (Venice, 1570, Book IV, chapter XVII: the plan on page 65, the elevation on page 66),
the book of ancient temples. He says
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

The plate also prints a few smaller figures: 1 foot 10 inches inside each of the two shallow
niches in the wall's outer face, 8 1/2 inches twice, 20 1/2 inches by the niche on the right, and
"2 m 3 1/2" by a column. It does not mark what each one spans, so this drawing does not use them.
Everything the table calls a reading was scaled off the plate against the printed 12 1/2 feet,
and the counts (sixteen columns, three circles of steps) were counted off it: they are this
drawing's reading too, and the sheet's notes table lists the readings.

The sheet's two dimensions print in Vicentine feet: 12 1/2 feet across the cella, the plate's
figure, drawn straight across the middle as the plate draws it; and 28 feet across the bottom
step, a reading.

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
- The step edges are rings of brick wall 40 mm thick, and the paving between them is a 64-sided
  polygon in two halves, because an outdoor surface has straight sides and no holes. A small
  paved threshold fills the doorway between the cella's floor and the peristyle.
- The plate prints no north point, and the sheet draws none (`north up hidden`): it keeps the
  plate's orientation, door at the bottom.

## By the numbers

Under `@chanmeng666/archlang` 1.71.0: one room, the cella, 21.44 m² to the wall's centreline and
19.04 m² net; one door; 16 columns; 54.52 m² of paving, the steps and the threshold. The whole is
28 Vicentine feet (10.0 m) across the bottom step. An A3 portrait sheet at 1:50, with the room schedule, a legend and the notes.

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

[Edit this plan live](https://playground.archlang.uk/#z=rTtrbxu3st_1KwY2LizZK1Wrh19BLiA1bmOc2GoVo0kRBAm1S2l5vFqqJBXZOOh_v5ghuS-tnODcBug5q50Hh8N5L30MDwmHB77eCG6MBLmE9yyD3wQ3SoLI4E5mRiohA5jLNb-GNzJjRsJUsTXLDA9gwVfbDNhCbg2E4_6gRxw3KcuC1jHEiu0yYEvDFZiEw07KONoamGSx4gx-Y2nKYiFhs12kQic8xjVv4a8tMyhAKhZKQMzT9ISpKBGGG7NVDNrh-KLfwQWmUj7C7R8BRAnb4Cof_7i9DWDDVhzOx71iBc0NCANsLbMVicKySPDMgOHrTcp1AEup8n1BwuLWMSyU3K4SAyspY3ASRGarOCxY9AgGJVwlptc6LkSBlfjGNfBvXD075ripP0TEMyMyDkvODSra7Hj6DWFRwjW0ZRbxTgCcRQm9Q5Sl3KrWMaxFtjVc56o1HDZKZEYHyNkkUluu1yQH0PYinqYsABYpqTWITIuYA0A4gPCnQY6ViSjhIDMQRgN7Ehrsv5GVMrSS7ETM7RY5saGTZGkKLIvtYjLdrjONCraCAYMl34FeszTlCpZitVVcw06YBA1lzdSjyFawS5ihHbeOQWYc9IZl-hpCWEppIOx75TjxSTeouYSD2UnQCUtTubO70FYXVrITDXKL5rBkEUc7ucRte3ZmJyIewKBffrl4rmoEfyg83YC2eTSANQyR4AhRmdtzr3UMD4nQZOm4pVhyDZk0sNWkqLU1jhs0B5MgBk81B6HBlMhONCjOYpGtAtARS3kMcmk3as-brZjItHGHbU_Rn3lxHu0wf98J6DVaUH4MTk_tgpqO1qEqFE4uQYsnw3nmD7V1jLaJGxYqSjkMStTWupzRWnxAEaz5dHL7MIni3DHQ_gS14RviPhgFMDgn5MFlmXHHWnwspQKnqwxqwr8qKQkRyAgzzhRXMMCTz5hSckfxh9lTvej3Yb2GKOVMwY49w9dUZOYrMP1IwjF6KbIezDJedlw0ylwOhrIPxxewXgfAcuv7JtKUdZU0MosZxUELEXjCG6mFkerZ2sTD2xt4_-fd3c3D_E-7Ux8uNCi5zeIAtLSqklsVcdgpYVB_GYeN4BFHYUn1jyKLrbK3itwQzXICkVxvZIZBTmgUJeIxMIPRVVFARuR8DY62bvmSFsigFtzs0BZMwlGV1n6Y4iUZHF8tnsCItXUkJQ0zAq0mi0HxZcoj_BnAJt1qG31VBPKbywp4wNaRilDiTYeshJZcokpgqeSaVjdskXJrrxnXVqPvbqc384fbm_flUGmtYiNSpg1X2vt2ER-8QRYhrSm2tI5BmFeQcWESXtijXamkGW8doPlaOJMnIxWKsoYGtc1wddgwcmgnSut4T5gAdglXvGThm62x-su3s58UIJOQSWUS2EiRGTxgihFCg07QbaxCMlRi-6vF3G4gEXHMs6-dV-hAjxy1nq-L4VRhtmT2GMkjmXFmsZDGyHWvRcZ-VCkoggPlxBH8pwWwzTDtrNctgA3bcAWTIWykMooJ0wIbCCG8HvdbADU5CZzweJtyUFKudQsg5SuexYSLbnL0plR81AqO4MeLjHKJ0fPlRQ-LiyM4-g01jsE6K5QV7Kf76yIll2N3NTsHBzLyfi62gakejlwwQrHmnNUTCKW3IuFc7ycNnzIOZAsPdmGeskXbJ4M8YpdxtGU9QtqaP9djfi3ie6Or1Q_oDyJKIJaUYbGKsCWESfgzFQ8BuaBLvzGq4mACsekjoP8tJQe3tAuLjIrGDdMavXsvczhp89CS57v9APKdqOOktiHlqAXAouhBmJTvOZS1Z2_IJ9pK7EjecB0pOJrY_FG1uFoF2h71xrDu1G0QzY5ESiSKz2NrOZi_U6ZWvLYf9sTttiuFhswKjFiwlcxYiqcnTJIHfA9HQpOQqffgfbX2AG2Qt8DygwzObku4mmyvrLDGpbfK4pF6E5lirecKi3bYLzbdO2q1AI7hPd8IBiJ7pEQuS4n8mlJNwp_gG0u3HBY8kpjjcs6wYSk3hvdaVFCvuU1QR8fjxeh8eO4W6Ha7XbdZmcvuA0L3v_9HzH2_hRaOJ6xsPGr3A-h3enBPgVNo6D73KEga-AVL_NcULyr_bBFeLXgomlGIRsr5LVGGg94YTuEX-AkGjjLfzwnaUuaM_Lop3LU3Nmp2PNMZMZ3fwhmEjrFlisZYeMw1VWZpCkWVizEteoS2K55zjj8TxzaxnM86Xs6iVD7xukpFxh3Vg1XLfAZdmN-6l-__dXsPr6HfGxaCFayoDaSSkdzC0Uwso9GV19HI0yQsXTq_ESy1RNcNEX5PR1PLMuwN6mIQS5a7medZK5P3VTQhhhM4s1ssTtLt5UTT7gKfi_bUNZ8Sh2mJg4NoK6z-S5n2IFc-8sZajcw_kvQolzAaQ8xXinNN1vwhr3j2jgnWnLvyh8erovolcQOI5JZyMTlgnkpPbBb1pv92Uog2_xlO0VS6MIFTmHjNvJ02oUzhFKYdEnHiRVti-OEYkHxu0Vhb2-YtsCcjSGIRPWZcU2xhaT6BUNGJBsOyFXdlmlV_XtvnXZk2EuNaIpW5hvaHSQBvJwObU9sfpgG8neIvxV29KAyst9qQaDjVEMbq1kuH742EJfrSBHDs8bLSfh1Yx3DKOIMHOIUH-AlGDuHDpEBoTzwWafDXQa5fR0QW8esgP5BBQdpAkZ_PPumHaWnV6f6q9siaV502rppT5EdeJbXBVjMM81gBVzzlms6aZ7Gm8yrcis7Nn2cRG712b8omScqbQNdSn3omI2-cN2XjpD1PDyPPb4rAmruozXgisxnTjqnGMP7p0ruhtYU-WshV_7pSz9l0LDNHZlN3YAlCqvX8pn6H1_AJM1Cvf3XZDy_wKbwa96_o3eCqP7gc49PwcnB-OcSn0UU4vCK88Xg8viC88-FoeEXQi_5F2CfoxcWwHxL0chiOLN7lZXg1CPHpajC8vKR3V-Pzq5F9uuxf2NWursYhPoWfS3m50k4XrVfVI1y3A3iwxjbMSOfebjfYvdC0aD-d00q2F4lSGT3uhOZQFCg2vlG9SdEMO2Oh4Wu0-4rKLHp4jARfSNB2h9onsNmQPxmuhFSlMPMAa4YvWQoLhQnSooONHX3ouvihImhrdAH0hy58mHYslN59wMiOkaUDisViq9Eroh1x-rtl_8NgaPUjsD4uWl5fRRXmbktLSpgMRc3sDMAOGqo7peT4hfh-d6tk14d2i3u5cTue37gNl1_4jU3qGyuE8Yn1n5CH9Dq_Qakqqp7fwBm-Kh-JfxdYlJupFbmQeVqVGZtoHMVU7YRpNNkv1K3bivBFvLTAg7VQSip4OkhA9v7FlEho7sPhqv-jxIsm4oM0KV82rje4-A5NwzKDi5KQOXXV8pi2xv0FvX5fgQeQ1Yt7OkCUNu8qJ9uzwkK2prM9jL54WbwXCBtEDC9_hNIc3pxNqKUWENvOWOdNou2_0CnycIxNqeraWGtDj4vHFoDnjUQYUchHRfx694Uazh8PlHtBMf99hr-dm-bu-wJiLXKiq9ppRPzaN8FOOmZg3P8fLNZNAr6_0vRNQWRG2uaq1k7-vxvIxlz1Tjxyl-FxtIblpNpm2usZtapPSnW5DoopaZRuYx5fl_IbFbAMe7LA1rfU0BtZqt1dTezzQw_uJgHcT65dOcuycrvkqq1SM4ArON55bV0uY2lJP-Ywr-BuGsD91E6jilIub6DQeGBSWdNWz1j86Orkdv9bU97ck-ps4Y4DY4QYmE0CmH30RdLdhJrUvMfw1d8ZlmynML_FwrM9sI-eZlqjcUXgSzT3k_1-5g7XusubnvtpAwqyvpt6lJmVdobg2Q9KO_uYs83pZkg3o5WtecWvrR1vZPq8klk5ed-7XH03Kfnc7KN9OZtUE7jFaILOcmiZ4V7yh1L6vcN8e1_J0veo5bu6V5doPEKQ43er-NPaSndOmvtJE8-Zg84-Nu6TTKlpj9Z7vrO_mqx-uwf3VujjgC7qe6uo4CBVscqemg9KVl_JnmdwQIvWFoIDWvTQup5nFYymc6pr9ZD8-1awbzVORy9YWtOem2z55wIvZQuewtHP6FtHPgOTq_Z7ow4OyDWOKNJaTtlwJbR5Tvk_lFdcv1mZ6wYYTJXBzGDbxrz39B8tMG7bT7uSPre5b5b0dVGLVdaDCTF2XyOo-4hSqXlsP68taQbPVKSD2ggGf1ltUc-FPzFwa0tuUxOzAV-mIoZY6KiXzxVn7-A1DErjTwd5U53P-eHhR3r7KQwgDKBL_332sD8trGuBOQyz0V84dO33eiNXj9AQp_bOcome4DW8__jpr88UtWfv4BR-_4TlxwhOQXwuoz4j6p811HAE3SouVU0bPB76hFto7g1NMw70NgDt6AnOCGkUQPTsAnb0BN3yS2eo9CbHODuE4Zj_Xe1zStZqJ_7_jKWWDfah_GnhujJzpDl-KqVqHI0ExRdkEi2W-I34BmsdYiC0m_L56xakbqxyldBcQSJWCc3cSb30QcI2y2jhWG15W3z_cPMb2s9g5E2RvqgVz5f-2VuVt6BhuYVtOuhRv37Kib0dEF70i2YWBfgkPlNVn8ek8kt3kO6VxTkMr80VsC9Y2SqydAmBtKbpOgP7Rp8x3fjbV5mMLiFAm-FXIPrMljD6Io4fa6gSJO6ZjQ0dmm4zOB918etX7EsQ_Laj8WxVhjFHC-PnGc4iqvMKlOHLgmVxmwWw8BMCuTVU2FtJ69XNwnrf-Wcbw-3P_udODhlXIGEJMqpABiXIsAIZfu7UVhtU4KMSZViBjEuQfgVyXkCuKoCL-mKXFfBlQXdRAVwVgKouwpIyaroI62tVNRKWVFLVSDgsIFVdhGVlVCHj-mpVjYSkkvJJ1anL0KZVyydWl7ZcDB_ea_nk6poqQ5s0XD7C2sHsL95wqGWKmkFU1NJgRxVBa_a3v3aT9VaUVbP9CrTBZyqHVPO1htUbPBV_siqUNULHFWhYg44q0EF1dVbdHavujlU1w6qaYVXdssK3S9B-BXretPpVBeWiyuCyArysAi8qwKsqsKoztMb9pWuaq6muqrnCF7yWKtCa0qo6Q09sUHsVh1TnT7gCOS8gh2kOr3hY3sP7PKyf72n34NEcPNCDZvA9GzpsgYct97DFf89fDnvbIS-tlBtF50PdCd68Wq9p3pMPH-2nIdc2nI9A4101rIywfKAi8NndDrKFou1R3LUIW81gFdjLp6ZF6TCfYdEe2HIIAwjThUQHJtA_Sm1v6L08vy14OR6OWWiZYTUbfleMF0j_CxlCz2hQMBr8mAzNpC_JkJsB3irSOIa-9qWbmx36obT7Njh21pFfiffnTHV-Gy3Em4dtJ5tNpGQWHTK20pj1RLuhosYbb7BIWfYIuElIBd60tYVxq37_xnYnfhCZm0EPbvEex35Ri91KqbClfvYj9a2unaVvsfljAN3Sz65H8o3t_MF-WT-DcWuvChbx61y_9ZL4zUcyHTsuxCsG8wfsHfEtnNr_73RqaPlUsYZW4hk2IocOOfQ8MRLhVSF8HjaSDB3JsMp_1Ig8csgjz3_UuLUyWonnsBG5LEAh80Onts0ySXmbpdY5FmueaSGzf7J3zj3I_e3JCzddSx61FnGcctvn1i_yvypd4SPu1b8PsFewrE-jg2Oc99ec8C-T8PqlY5r1YCrxSjReq8I-GNmgscdibTP-_BYjQvd_2_YBJ1H4N0N9MPzJwJHfjDkqE7kQk8caOAMcgP-CfA7C6qzpAizdFDR049O2jxsl_80js3f_E_8O64gw6MrRl8UzHE1UlLxj2eqI8tnfrf8D)

The link carries the whole source in its fragment. Change `F` and the whole temple scales with the
foot; change `RCOL` and the ring of columns moves out or in.
