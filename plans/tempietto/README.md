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
niches in the wall's outer face, 8 1/2 inches three times, 20 1/2 inches by the niche on the right,
and "2 m 3 1/2" by two columns. It does not mark what each one spans, so this drawing does not use them.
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

[Edit this plan live](https://playground.archlang.uk/#z=rTtrbxu3st_1KwY2LizZK1Wrh19BLiA1bmOc2GoVo0kRBAm1S2l5vFqqJBXZOOh_v5ghuS-tnODcBug5q50Hh8N5L30MDwmHB77eCG6MBLmE9yyD3wQ3SoLI4E5mRiohA5jLNb-GNzJjRsJUsTXLDA9gwVfbDNhCbg2E4_6gRxw3KcuC1jHEiu0yYEvDFZiEw07KONoamGSx4gx-Y2nKYiFhs12kQic8xjVv4a8tMyhAKhZKQMzT9ISpKBGGG7NVDNrh-KLfwQWmUj7C7R8BRAnb4Cof_7i9DWDDVhzOx71iBc0NCANsLbMVicKySPDMgOHrTcp1AEup8n1BwuLWMSyU3K4SAyspY3ASRGarOCxY9AgGJVwlptc6LkSBlfjGNfBvXD075ripP0TEMyMyDkvODSra7Hj6DWFRwjW0ZRbxTgCcRQm9Q5Sl3KrWMaxFtjVc56o1HDZKZEYHyNkkUluu1yQH0PYinqYsABYpqTWITIuYA0A4gPCnQY6ViSjhIDMQRgN7Ehrsv5GVMrSS7ETM7RY5saGTZGkKLIvtYjLdrjONCraCAYMl34FeszTlCpZitVVcw06YBA1lzdSjyFawS5ihHbeOQWYc9IZl-hpCWEppIOx75TjxSTeouYSD2UnQCUtTubO70FYXVrITDXKL5rBkEUc7ucRte3YmUZyDEWs89kG_DFo8V_WCPxSecUCbPRrAGoZIcESoO-n33msdw0MiNJk87i2WXEMmDWw1aWxtreQG7cIkiMFTzUGgOAXZiQbFWSyyVQA6YimPQS7tju3BsxUTmTbu1O1x-sMvDqYd5u87Ab1GU8rPwymsXVDTGTtUhcLJJWjxZDjP_A5bx2ikwCASKko5DErU1syc9Vp8QBGsHXVyQ7Gatwy0P0pt-Ia4D0YBDM4JeXBZZtyxph9LqcDpKoOa8K9KSkIEssaMM8UVDNAEMqaU3FEgYvZgL_p9WK8hSjlTsGPP8DUVmfkKTD-ScIxeiqwHs4yXPRitM5eDoezD8QWs1wGw3Ay_iTRlXSWNzGJGAdFCBJ7wRmphpHq2NvHw9gbe_3l3d_Mw_9Pu1McNDUpuszgALa2q5FZFHHZKGNRfxmEjeMRRWFL9o8hiq-ytIn9Es5xAJNcbmWG0ExpFiXgMzGCYVRSZETlfg6O5W76kBTKoBTc7tAWTcFSltR-meEkGx1eLJ-ta6CBKGmYEWk0Wg-LLlEf4M4BNutU2DKsI5DeXHvCArSMVMcWbDlkJLblElcBSyTWtbtgi5dZeM66tRt_dTm_mD7c378sx01rFRqRMG660d-8iUHiDLGJbU5BpHYMwryDjwiS8sEe7Ukkz3jpA87VwJk9GKhSlDw1qm-HqsGHk0E6U1vGeMAHsEq54ycI3W2P1l29nPztAJiGTyiSwkSIzeMAUI4QGnaDbWIVkqMT2V4u53UAi4phnXzuv0IEeOWo9XxfjqsK0yewxkkcy48xiIY2R616LjP2oUlkEB-qKI_hPC2CbYf5Zr1sAG7bhCiZD2EhlFBOmBTYQQng97rcAanISOOHxNuWgpFzrFkDKVzyLCRfd5OhNqQqpVR7Bj1cb5Vqj5-uMHlYZR3D0G2ocg3VWKCvYz_vXRW4ux-5qmg4OpOb9pGwDUz0cuWCEYs05qycQynBFwrneTxo-ZRzIFh7swjxli7ZPBnnELuNoy3qEtDV_rsf8WsT3RlcrJNAfRJRALCnDYjlhawmT8GeqIgJyQZd-Y1TFwQRi00dA_1tKDm5pFxYZVY8bpjV6917mcNLmoSXPd_sB5DtRx0ltQ8pRC4BF0YMwKd9zKGvP3pBPtJXYkbzhOlJwNLH5o2pxtVK0PeqNYd2p2yCaHYmUSBSfx9ZyMH-nTK14bT_sidttVwoNmRUYsWArmbEUT0-YJA_4Ho6EJiFT78H7au0B2iBvgeUHGZzdlnBl2V5ZYY1Lb5XFI_UmMuVBXli0w36x6d5RqwVwDO_5RjAQ2SMlcllK5NeUahL-BN9YuuWw4JFcc11whg1LuTG816LKes1tgjo6Hi9G58Nzt0C32-26zcpcdh8Quv_9P2LuGy-0cDxhZeNRux9Av9ODewqcQkP3uUdB0sAvWOu_pnhR-Wer8WrBQ9GMQjRSzm-JMhz0xnAKv8BPMHCU-X5O0JYyZ-TXTeGuvbFRs-OZzojp_BbOIHSMLVM0xsJjrqkyS1MoqlyMadEjtF3xnHP8mTi2ieV81vFyFqXyiddVKjLuqB6sWuYz6ML81r18_6_be3gN_d6wEKxgRf0glYzkFo5mYhmNrryORp4mYenS-Y1gqSW6bojwezqaWpZhb1AXg1iy3M08z1qZvK-iCTGcwJndYnGSbi8nmnYX-Fy0p675lDhMSxwcRFth9V_KtAe58pE31mpk_pGkR7mE0RhivlKca7LmD3nFs3dMsObclT88XhXVL4kbQCS3lIvJAfNUemKzqDf9t5NCtPnPcIqm0oUJnMLEa-bttAllCqcw7ZCIEy_aEsMPx4Dkc4vG2to2b4E9GUESi-gx45piC0vzUYSKTjQYlq24K9Os-vPaPu_KtJEY1xKpzDW0P0wCeDsZ2Jza_jAN4O0Ufynu6kVhYL3VhkTD8YYwVrdeOnxvJCzRlyaA84-XlfbrwDqGU8YZPMApPMBPMHIIHyYFQnvisUiDvw5y_ToisohfB_mBDArSBor8fPZJP0xLq073V7VH1rzqtHHVnCI_8iqpDbaaYZjHCrjiKdd01jyLNZ1X4VZ0bv48i9jotXtTNklS3gS6lvrUMxl547wpGyfteXoYeX5TBNbcRW3GE5nNmHZeNYbxT5feDa0t9NFCrvrXlXrOpmOZOTKbugNLEFKt5zf1O7yGT5iBev2ry354gU_h1bh_Re8GV_3B5RifhpeD88shPo0uwuEV4Y3H4_EF4Z0PR8Mrgl70L8I-QS8uhv2QoJfDcGTxLi_Dq0GIT1eD4eUlvbsan1-N7NNl_8KudnU1DvEp_FzKy5V2umi9qh7huh3AgzW2YUY693a7we6FBkb76ZxWsr1IlMrocSc0h6JAsfGN6k2KZtgZCw1fo91XVGbRw2Mk-EKCtjvUPoHNhvzJcCWkKoWZB1gzfMlSWChMkBYdbOzoQ9fFDxVBW6MLoD904cO0Y6H07gNGdowsHVAsFluNXhHtiNPfLfsfBkOrH4H1cdHy-iqqMHdbWlLCZChqZmcAdtBQ3Sklxy_E97tbJbs-tFvcy43b8fzGbbj8wm9sUt9YIYxPrP-EPKTX-Q1KVVH1_AbO8FX5SPy7wKLcTK3IhczTqszYROMopmonTKPJfqFu3VaEL-KlBR6shVJSwdNBArL3L6ZEQnMfDlf9HyVeNBEfpEn5snG9wcV3aBqWGVyUhMypq5bHtDXuL-j1-wo8gKxe3NMBorR5VznZnhUWsjWd7WH0xcvivUDYIGJ4-SOU5vDmbEIttYDYdsY6bxJt_4VOkYdjbEpV18ZaG3pcPLYAPG8kwohCPiri17sv1HD-eKDcC4r57zP87dw0d98XEGuRE13VTiPi174JdtIxA-P-_2CxbhLw_ZWmbwoiM9I2V7V28v_dQDbmqnfikbsMj6M1LCfVNtNez6hVfVKqy3VQTEmjdBvz-LqU36iAZdiTBba-pYbeyFLt7mpinx96cDcJ4H5y7cpZlpXbJVdtlZoBXMHxzmvrchlLS_oxh3kFd9MA7qd2GlWUcnkDhcYDk8qatnrG4kdXJ7f7H53y5p5UZwt3HBgjxMBsEsDsoy-S7ibUpOY9hq_-zrBkO4X5LRae7YF99DTTGo0rAl-iuZ_s9zN3uNZd3vTcTxtQkPXd1KPMrLQzBM9-UNrZx5xtTjdDuhmtbM0rfm3teCPT55XMysn73uXqu0nJ52Yf7cvZpJrALUYTdJZDywz3kj-U0u8d5tv7Spa-Ry3f1b26ROMRghy_W8Wf1la6c9LcT5p4zhx09rFxn2RKTXu03vOd_dVk9ds9uLdCHwd0Ud9bRQUHqYpV9tR8ULL6SvY8gwNatLYQHNCih9b1PKtgNJ1TXauH5N-3gn2rcTp6wdKa9txkyz8XeClb8BSOfkbfOvIZmFy13xt1cECucUSR1nLKhiuhzXPK_6G84vrNylw3wGCqDGYG2zbmvaf_aIFx237alfS5zX2zpK-LWqyyHkyIsfsaQd1HlErNY_t5bUkzeKYiHdRGMPjLaot6LvyJgVtbcpuamA34MhUxxEJHvXyuOHsHr2FQGn86yJvqfM4PDz_S209hAGEAXfrvs4f9aWFdC8xhmI3-wqFrv9cbuXqEhji1d5ZL9ASv4f3HT399pqg9ewen8PsnLD9GcAricxn1GVH_rKGGI-hWcalq2uDx0CfcQnNvaJpxoLcBaEdPcEZIowCiZxewoyfoll86Q6U3OcbZIQzH_O9qn1OyVjvx_2cstWywD-VPC9eVmSPN8VMpVeNoJCi-IJNoscRvxDdY6xADod2Uz1-3IHVjlauE5goSsUpo5k7qpQ8StllGC8dqy9vi-4eb39B-BiNvivRFrXi-9M_eqrwFDcstbNNBj_r1U07s7YDwol80syjAJ_GZqvo8JpVfuoN0ryzOYXhtroB9wcpWkaVLCKQ1TdcZ2Df6jOnG377KZHQJAdoMvwLRZ7aE0Rdx_FhDlSBxz2xs6NB0m8H5qItfv2JfguC3HY1nqzKMOVoYP89wFlGdV6AMXxYsi9ssgIWfEMitocLeSlqvbhbW-84_2xhuf_Y_d3LIuAIJS5BRBTIoQYYVyPBzp7baoAIflSjDCmRcgvQrkPMCclUBXNQXu6yALwu6iwrgqgBUdRGWlFHTRVhfq6qRsKSSqkbCYQGp6iIsK6MKGddXq2okJJWUT6pOXYY2rVo-sbq05WL48F7LJ1fXVBnapOHyEdYOZn_xhkMtU9QMoqKWBjuqCFqzv_21m6y3oqya7VegDT5TOaSarzWs3uCp-JNVoawROq5Awxp0VIEOqquz6u5YdXesqhlW1Qyr6pYVvl2C9ivQ86bVryooF1UGlxXgZRV4UQFeVYFVnaE17i9d01xNdVXNFb7gtVSB1pRW1Rl6YoPaqzikOn_CFch5ATlMc3jFw_Ie3udh_XxPuweP5uCBHjSD79nQYQs8bLmHLf57_nLY2w55aaXcKDof6k7w5tV6TfOefPhoPw25tuF8BBrvqmFlhOUDFYHP7naQLRRtj-KuRdhqBqvAXj41LUqH-QyL9sCWQxhAmC4kOjCB_lFqe0Pv5fltwcvxcMxCywyr2fC7YrxA-l_IEHpGg4LR4MdkaCZ9SYbcDPBWkcYx9LUv3dzs0A-l3bfBsbOO_G68P2eq89toId48bDvZbCIls-iQsZXGrCfaDRU13niDRcqyR8BNQirwpq0tjFv1-ze2O_GDyNwMenCL9zj2i1q6z14UttTPfqS-1bWz9C02fwygW_rZ9Ui-sZ0_2C_rZzBu7VXBIn6d67deEr_5SKZjx4V4xWD-gL0jvoVT-_-dTg0tnyrW0Eo8w0bk0CGHnidGIrwqhM_DRpKhIxlW-Y8akUcOeeT5jxq3VkYr8Rw2IpcFKGR-6NS2WSYpb7PUOsdizTMtZPZP9s65B7k_QnnhpmvJo9YijlNu-9z6Rf5XpSt8xL369wH2Cpb1aXRwjPP-mhP-iRJev3RMsx5MJV6JxmtV2AcjGzT2WKxtxp_fYkTo_m_bPuAkCv94qA-GPxk48psxR2UiF2LyWANngAPwX5DPQVidNV2ApZuChm582vZxo-S_eWT27n_iH2QdEQZdOfqyeIajiYqSdyxbHVE--7v1fw)

The link carries the whole source in its fragment. Change `F` and the whole temple scales with the
foot; change `RCOL` and the ring of columns moves out or in.
