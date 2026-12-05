# Monticello: the Principal Floor

**Thomas Jefferson's house, drawn after sheet 3 of the HABS drawings of Monticello. The sheet
prints the size of each room it sizes, and the table below sets each beside the drawn room; the
front of each wing is written once and mirrored.**

![Monticello, principal floor](plan.png)

Thomas Jefferson built Monticello on a hilltop outside Charlottesville, Virginia, and spent much of
his life rebuilding it: the house that stands is the enlarged, domed one he worked on from 1796
until 1809. Between 1989 and 1992 the Monticello Recording Project drew it for HABS, the National
Park Service's collection of drawings of American buildings, as HABS VA-241: 32 sheets, held by
the Library of Congress. Sheet 3, titled "FIRST FLOOR PLAN", is the plan of the principal floor.
It prints the size of most rooms in feet and inches; the privy is named but not sized, and nor are
the stair halls and closets. As a work of the United States government it is in the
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
| Stair halls, closets | not sized | | this drawing's reading |
| Privy | named, not sized | | 1.82 m², this drawing's reading |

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
and porches. The sheet's two dimensions are this drawing's readings, printed to the nearest inch:
108 ft 7 in (33.1 m) across, from the piazza's outer face to the conservatory's, and 64 ft 5 in
(19.6 m) from the wings' entrance face to the front of the parlour's bay. An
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

[Edit this plan live](https://playground.archlang.uk/#z=tVttb-M4kv7uX1FwPtjetjXWi1-SQQ5wp5NO3_YmQSd9mexiESgyHWtHlryinJc5zH8_VJGUSFF24txdgBm4KfKpYrHqYVEqHsDfsrSII5YkWR-KJYN1HqdRvA4TWCRZljvwJQ-fUwgXBcvhfPb5Gv5rNvACtw98yVgBPmQL8D05OAlT_HexZK2DOhR0sQuN6nDInlMo4iJhEHNon337cX0DZ98vL3_A1ffZRbvXhzkJXmQ5QVd6wg8WZfk8Th_hKs_-xaICuu7h9HDgHh56PQjTOSxZMoeHV6nH9_ghD_NXVOwkSx9zxrkDN0oXlC9EPcfFkmSxtMjDNGKwyLO0gCKj1iJb9yHkrQNYspz9CmmWF0scLZ8nbFE4rYPWAZz9uPwb3JyfwvX56emNlBX_wSAuyCgFhzgFFkZLyLNshc34mPdhgQrhDOI0WmJDnPJ4zgj_OUwSlN6Vy_T0isLTcMXm8LApIM0EzLxPCGmWQ5iLobwI4xyWCEDPoiTjrOC9I1IX4FRN-DxMEgAAb9IZuG4bXsDzO4PDNrbBVZgn2SaH8g97-arTtE1QF2SVy6gIH7MUO7lBZ-AOsZc7ou74p5ak_Kv30rCu_73Bedi9AoF1nW1299KwrkLOw0fRLegMRm1A7XGyOlatl0-93DH2J6wbFsIPXLhS-5FAeAHX7Qw8c46zNGUv1GtY6oW_BNaXOEVPruDcaWcwFljTzmAosD6zea4LpGcT0csv9bqKwz_-CKtO4LlqGV1P_MI5Fpv5K5yED3HKippEt9SrdImrLC_iKKNe0l6HpUucZCln-VNYZHIxUaLUyytt_zXM5ywtkQDcieqFWBPpXlmOPg8Xp6D8akoG68PFLTYFWhPh7vd3TbgjCTJp9wGuCXdcNlE4XC5EuD9nsIgfNzmGYZYST2E7rkOHw5ytiyXMicYUlQgSzIolyyEuODzH82IJYZRnnENcOHD6xPLX1oGI-geWZM8V-xCLZFwwBVeBTzAYt31gLxFbF_CM7AMhfP_2-fTHzR3w8JULmc8xZ4KAbs6_XcOXH7PbbxdfO9fw43T25dvFVwduaWxFPDwueL8ilw4Uyzj6PWWcM9meiUAOE4iyPGU5R8sr86zFgvIORFmyWaWCXHjB1lxwkMk9OvVURoN5xnhJXgiPcZyzcA7ZYqH1Iz6X5orTRwcuUwaLLCMG94eBM4XVSs3_FL7P7i5_3kibQxKLFXzO46JgKYQcQpjHvCAf3yDREvn2gcW0fmR9sZVB-EJrn2ebx6WcfjkfImNBjEfwknY3PciES4j9AXH68MK1BxxJRuwKYoNZh3nBq30TTYszlEsQLeNVyl7hgRXPjBFEnAMXfIfLyEtF7NUiY2YpwkbZap2lDOUlYcTmUDzHERMyOIuydA6rOM-znM2FFYWHfTu9FrpmG0wByFGUYWgmaIsFyRGOHIrFFViqpzAG9uwDz-REDfaIshXjKKTGWtN2OT2TuYrwd4oTsUTpY4L7YIh2Qpu3DijibvS9stQvhDTM8-xZBeIylhISydkhcjb6IuYEqBPGIWehRCSf5h1YJPHjUoXQIs4ZWVatm_D0Drpv8sRw68aJ_CdbLFjOs7TD4YHhTk_gYRJlT4zMiLFAqv4qpiaexLjMkK0Z7ReaM7QOyu2h0VBOi9Ky9huZXhv-uwWwSVGZ1aoFsA7XLIeZR2Geh3HRAuBRmDBwj9zhsAVyUTHvoUdLNt8k0iVbAAl7ZOmcuhWMQ_uDiWRdz_67U8F-Y-bXhvZZnq0qYjkSP-38jIijlqCRQpL2qvgXO5fJSKWzldTUhvaPN2ntSBL8PiQtnb-MefK-fRm5D8_LOFpuI2bU_sYI-Q43KOHdBODAhXLwIyNoRFT1YREXhaA_pbEVJ067BRBG0Q2dIDTX7nDbXyyXUx4nQb4wHuXQnsFTnCQhhA8Y8K47lNk4bd8OzKRJ2Vw5ACQsnKOryANAeWwg00qyx72jmgg9KQfIfQMtjxu_xmEY5hwhQkXNUqYDp-gYtDsts2TOabcQm8Eg5ku1IRSCknB76UMIa5HRCkXkw4cw-p1-zEUKWjEIC8U_pJq0dH21EGU3TiQTKTbOqh2hD__KYjTUw6viLLVuMIO1yFJJE4iMLQA9scwuWDpHp8RDWQh8hZajQEP9KTqEvzvtVgtw0Irmu4L2weghGPtjaj-AwWAwEMbIMpmh0X4elpSfMk699v4jkivgDOBYRLlsmP0GxzAKnEP4Cz40_g40r1goHhJxxOaPzAiXAQt5ISYtkUWCcYwSBrBBePWAlw8-GQ9eX7tP-OCpUZd6_lpqRPlHRzsJhxET9pyJdFajT5VG8Wq4mF-ZUxUZkQREiMfI4o7U7-c5HIPrOd6osg5GSUeskAyRDieX52rQFxzkO75m0pJJhChpR8u3KydWWCdwDN7UORxXWPWUi9xNy7jEER1zNpFwKajrK8Q6dIKghGLp3MyWjFC0co4Oh2fGC5qDQv0sFBxpk9WniOQooksNuEF_9B1XmlTLFRrtoeJdDcdJBEPH1eRpsxBEXs5C0pwIaoUwEwi-ZytgzLZUQacBBXKJICNnrK2LNHeH141X7kWU-kmAWwngVQBqqhoC0Vjj-L9jFPvOVPNMMU1ttK54I8hf4RinMoDAGY9Vo6cafWfiq0YfG2-p0fNUY6AaA8cdqcYRKuaMD-UCUf6t7SeYWIavFKxfjPg-sqKwjFEVjndDOIahExjO1sQFsjtG71h6mhm9ZXfNle9c0txV__RE7AfQYGF0ORzaly_ytlHiHdrNHTuur5ytzOalu1RLrZ2Z1Gg0sDd0xroKwrfLLqML7DNypl7Zci1axmpJ7tDjvYkzGVtKGA6vuo9pxyhDGheBToLvZq27CSJ4znALQi2m76bYfeR43vstTTxkWPpKgASuHdZN52E17BDj0C93xzsXfSyYOIel9Vz0i-BQhJrhdI_i1ZHuckiHo4ngWDiQ6bLl_phN5kW5hmfop0FpLpH_YMSS1Vqy2-lvN-T-h9oG-u1CtE2pzUwpqvz3iF4RUQIzhxwX70MZBaYUFKPx_BiPjQmwl4LlMb0El1k_abkKsTlM4CGPo9_p6AbQfeHdn-e9Pm76d-e9HnRf0h0NQ9Xw13rDpWxwez0JrDV6qtfftzVMVcPttoZDHThQ0kr5N9tb3Pos7JbPOvhINp5RL97QoA0zGyQyN6VXlq5pya2ZcGPCZsNUNWhGq6BN0_K68bmxRKLBXERuLDMBk3O2AP6s58WKNyjLEWdQcmb1vqhfvjVTH2NEDhBqb4zA9OED-JbK_bEEecFT8SpONxw2R1UeHtNpZdivvTMzv6qA9vYKNbwnpbs96fgUMvgWLS5iSkhUqHiU9daDBbpDGGDi9xc404xWb_R7PfhzNz6SwxZ0zwQSjed7oTcFugS6rIC8Et2z0fE_mRXrZgu5MLVowAXozn7rw7C3tTslr1Z3dch_qfmUSDGOqm1BcvMHWdHgRcS8TxsNNnQmoy0rvpMJr6S1DBF8bxEW-_LtItAgW2bRvOx1fW0StOCbZ7AFntfh60xoGUitaZMQ15lM37ESliRhphbI925CEqyz5BUTuYZVfMvmlrgkfGAJtI1Pnm3YcCZS1ldNdjnBJvGNqjdvKOaWY21K5talFJRfW6VqSfwUp49omDl-So_nxyIU59nmIWFlRCoziC9PgTOeSm-lhRMZBcfQFi-hliI1V5BFVq5pA-5ViatBGo6gIVcpoAYuk7kG7LMK2xn67g6VFbDJN2LfeP543rWDb9J7-cbq_RsALulVTyN_vWFSi6X0Hg8c90W2_qCEoO5FQbOEh6z4oITRRV0EtZgyxKHlA_NQedS4LmRsyShYuFXAdtq00lBfWwpDBXttUKI8jm3huR00Z83MSBlNQdX7q30SGQT9Uqe7LyZta4ymTsQGo1np_8m2htKXvXqDdTjQ81PJaEZpiMlrlYbpvTylGypaGllnmPO6RrrOhgKiUkTKr07VmgL0fcSQbwWzJe68Hox6dEr51wgsBUdxHm2SEJfZEC5fPjSLb4x0Oy7t2DUMIMtb3lBEfBZq1mMLH1jBuzsIJk3MKDU9IelSRV5kefjI9J1ZMrKunHUctXzS8tqdHN3MFBaX6IdetXWTdjvti-9nDO0to7wt2Txbvn2Qltqp6qVtEajYrinpsSja4pxmEtpyhtddQ2qn1UNJBYU-ZeqDaYOmgec7nltmD34tM0n11KEMri1Q7tAZVUhOPcupYQma2gLle86khPKcyU4sOcEa0tUb8yvTEj05Um_hdSRPuX2wBUZlH-b0kKvqSEM92rdBYZphQAkmqWH5Yy32LKhqC3xTKeVEwbB57YwtXEMrWN1QijCmuhvsSEWrjz86ymioxenbIHLJzHRWfCn6_0ln-YfSTV7fc3j357W-Lf1pi9gz39REjK4tGdRkCqE36vfPe8q4Nklfb6nnm0oEfSn_oJSZkjLTGkwh8hvSnhJm9WnMtA3DFPDA5v-L9R7XBdhmom9o-ybmNZWpwa836JtebWlEWVRzUj4a73hH87k-sc_6xmRK-WBWzusbIt-VlatPRNWW2_Q-13rja70T9uoucbKtQUsHZI2U3GyzxSKO9EyL2_k4r6ffvJ6gN4nWM2aVD2uV21vzcW7l47yefu-O6qCuwV4ZOW_IyN8kwwbqsvnNMMJ7cnJu5-Tv4Eyb4qzofl_OLb7YG7Jtq29lpZmlyszyQVEqv80TRRlns_xGlrVIyzaFStgRWsrdFHESF_prQKNGyZBvzdaKQCtGrS875kezpi9EFinqtKnWTtNxpxOpCq5GH7IYsZkibTprZryG166yUnV7tFNRmaGcpYu1pPttI83f5exPd_bnvRtryoZZSk7Rim9NZzZSRa6fYdzGNFh-h9DSRd54huHvPcPUsBrOMPzdZxgDq1pJHao8MDQePXjj0YM3ZPkaEnHaNqja0YM3HT00Cthq9yq31NBUAYcO5Y-0gH_fKWYnzGyXNpSG6kcHZK363GQseF6zF1TZpgZUq75SNebI-bIqvTDcXTtqjU3wsg7N0GnPc5VMh-ooMmT9w3fCEJXUQPY8nBmGqY5oz3E6z54_WDS644h2IC_o6Pck5_GKpZx8qMC6Ei6_z2LBqyznpYtGTJZdv4oKdnnZUgwhaLpRI8oxxeVCGszwAsOS945UIV_t7qNP19mwJ_4C95dpW125oG8uBI0G62sdtO5B2V1WBuMzvFMHE9WT_uVjT_PqTatWUDanYm5RpB5zHDYlAb8q1VWtkKZ4V9VB9XT9uuUbl4PaQxwiqaynpuGLaXSNeude40WhsgKpJYprUeFRZzAE_5dpW1wdUb6jRtDxX5Xsa3lGrZZKFjUJtj4wbgx0OK0tXomSJUu3WLDmO-54IuuYhNDy1cvEURtkFci3F1oMWEO8oTO1hviOO5nUoqc2EonbOfzYyEY1fce1P2maQ6k2euJoxRD6F1Hfqwe8NfrTjtGut1u4aV733fb1nYmeSuxj4KASpw_1htN3WHhia-o73qT-BdZSeOocyqHjoTPx3jVN_u5RWGcUI3EMHcdXNT6GfJU2uxNnBJ8Aj_vxVri6GnsN1sulsk2B4X7UfA1oIWoFxC3WfZn_xkDU70eK-6CC7-XVW5Qob86K6yl9dT0Xn8jbtXPG1r8SNhV2ibsT5VUn2iXUtZo-hI9hnPKiKi4Xt-jwDp0klatTUds-GcEvoCphr76KxtFUazybnWDfn-cwoFJiTCk2BW3DazyOYGKhtpl7dZdG_9xwdSrWZ-B6wktw0bY3DsVvFNuTNUyqkE62vb52R476kLKjbdir5A_tUhF5gbndNCGx-TRP56sUpz7UuK7j-7W2kTOVDDsOnGAk52e1anOzUXhdVNUwGTsj9eGo3ianad7SNif5JPPBctnoSpkKxmppJpSbkYN1kUKvTpFIei_dQNYD9RphpfFM0JqWGuhXCXq4HZG8_T5l1bt9-CTq2j_B1JkqxvSki4odo9Idu0gh2E4_y5cFCN1sHim1YqnbRqlT2doszvf3E8er_FxNsml2gaeJG01LcYG3p7iKRm9NcQ3T0uQ0GrGkPnldsQ8ecRe9YoWuzGt6R4Jbw-rqkZmmGvfaVBooyo8O9FEiNaQrZVjhuspyVt4mo9OVvFImiewErxl5chJGDeoabwrm3eilD9Hrm1WoJ1-QHav3xOssWjI5CKAbvcAn0ScQcGEeUevAaM3DebyRYEHZ59P2PoSvikBpPj_hGP4xcH0n6MMACaUP4v_Y9M_axhtIDeVcKTE6-fmP-J9lajRwh46qiN7eaxI4AXWiWlTRDUnQd-Q7l_HI8aiDesjth9UeXB6I_i_PX_Wbbctsw5lxweF9N38W4iYr9qGrdXFBd-JasOMqjap0Nu5vGGm_A58zrLemo6Ge-JcHO3FdVu3p6t4mC3O8w4HHPXTpebySuZMRtwP8vjz4D5EY2U_w3RW-dB5CwV4KaLvDKSwKmECctuugY9o3EUtrQGo4q6ihBjcOEG1EaHiPky70SseTV7q1671tekB3h-8fXqE9y6Pl9zB9bJN7_dn6Hw)

The link carries the whole source in its fragment. Every line is a distance in feet from the
axis, so moving one wall is one number.
