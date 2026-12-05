# The Pantheon, Rome

**The rotunda and portico of the Pantheon, drawn after the plan in J. H. Middleton's *The Remains
of Ancient Rome*. The three figures his text gives are drawn as given; the wall between the
recesses is one arc, written once and placed six times.**

![The Pantheon, plan](plan.png)

The Pantheon is a round hall 142 1/2 feet across under a concrete dome, entered from a portico of
granite columns. J. H. Middleton's *The Remains of Ancient Rome* (London, 1892) gives it a plan,
Fig. 67 on page 127 of volume II, and several pages of description. His figure shades the
rotunda as the work of Agrippa, 27 B.C.; the building standing today is now dated to Hadrian's
rebuilding in the 120s. The book is in the public domain, and this drawing follows its figure and
its text. Volume II is on the
[Internet Archive](https://archive.org/details/remainsofancient02middiala/page/n144).

## What Middleton says, and what the source does with it

Fig. 67 prints no figures and no scale. Middleton's text gives three, in English feet, and the
source keeps them in feet through one constant:

```arch
let F   = 304.8              # one English foot, in mm
```

| Part | In Middleton | In the source | `describe` |
| --- | --- | --- | --- |
| Rotunda, across inside | "142 feet 6 inches" (p. 130) | `RI = 142.5 * F / 2` | 1609.99 m² net with the recesses (1929.16 m² to the centreline of the wall's inner layer) |
| Rotunda wall | "nearly 20 feet thick" (p. 134) | `RO = RI + 20 * F` | |
| Portico | "eight columns on its front and three at the sides" (p. 136) | eight across the front, three deep at each side | 543.55 m² (an `outdoor`, not a room; it runs in through the entrance block to the door) |
| Seven recesses | drawn, not sized | 22 feet wide, 11 deep, this drawing's reading | part of the rotunda |
| Columns across the recesses | drawn, not sized | 3 1/2 feet thick, 11 feet apart, this drawing's reading | |
| Entrance block | drawn, not sized | 108 feet wide, its face 102 1/2 feet from the centre, two niches 18 1/2 feet across, this drawing's reading | |
| Door | drawn, not sized | 21 feet, this drawing's reading | |
| Portico columns | drawn, not sized | 5 1/2 feet thick, 14 2/5 feet apart, rows 13 4/5 feet apart, the portico 112 feet wide, this drawing's reading | |

Every reading was scaled off Fig. 67 against the 142 1/2 feet of the text, and the sheet's notes
table lists them.

## One arc of wall, placed six times

The rotunda is round, but `place` turns a component by quarter turns and reflections. The wall
between two recesses is one arc, so the source writes the arc from the recess at the top to the
one at the upper right once, and places it six times:

```arch
place piece() as top_r at (0, 0)
place piece() as top_l at (0, 0) mirror x
place piece() as right_t at (0, 0) rotate 90 mirror x
place piece() as right_b at (0, 0) rotate 90
place piece() as left_t at (0, 0) rotate 270
place piece() as left_b at (0, 0) rotate 270 mirror x
```

The seventh and eighth gaps hold the door, on an arc of its own, and the apse opposite it. The
round recesses are one component turned three ways, the square recesses on the diagonals another
turned four ways, and the entrance block one half, mirrored. The rotunda's outline is a polygon
of arcs that follows the wall's inner layer into every recess, so `describe` reports its area
from the arcs.

A wall's free end is drawn squared off, half its thickness on along the arc. Each piece of the
ring therefore stops short, at an end computed so that its squared end meets the edge of the
recess.

## Liberties

This is an illustration drawn after a published figure, not a record of the building.

- Fig. 67 draws the rotunda wall hollowed by chambers that open to the outside, and shrines on
  its inner face between the recesses. Neither is drawn: the wall is drawn solid.
- The apse opposite the door is drawn like the side recesses, though the figure draws it a
  little deeper.
- The stairs in the thickness of the entrance block are not drawn.
- The columns are round: each is a closed run of two arcs, a wall whose faces close into a solid
  disc.
- North is down the sheet, as in Middleton's figure: the portico faces north.

## By the numbers

Under `@chanmeng666/archlang` 1.71.0: one room, the rotunda, 1929.16 m² to the centreline and
1609.99 m² net; one opening, the door; 28 columns, 16 in the portico and 12 across the recesses;
543.55 m² of portico. The sheet's dimensions print in feet: 142 ft 6 in across the rotunda
inside, Middleton's figure, drawn straight across the middle; and, as this drawing's readings
rounded, 182 ft 6 in (55.6 m) across the drum, 112 ft across the portico, and 240 ft (73.1 m)
from the back of the rotunda to the portico's front edge. An A2 portrait sheet at 1:200, with the room schedule, a
legend and the notes.

`validate --strict` and `lint` are both clean ([lint.txt](lint.txt), [lint.json](lint.json)).

The 3D preview beside the plan comes from the same file. Its walls stand at the default storey
height, and the dome is not modelled: a dome draws nothing in a plan.

## Reproduce it

```bash
npm install
npm run render pantheon       # plan.svg + plan.png
npm run overlay pantheon      # plan-annotated.svg + .png
npx -y @chanmeng666/archlang validate plans/pantheon/plan.arch --strict --json
npx -y @chanmeng666/archlang lint     plans/pantheon/plan.arch --json > plans/pantheon/lint.json
npx -y @chanmeng666/archlang describe plans/pantheon/plan.arch --json > plans/pantheon/describe.json
```

## Open it in the playground

[Edit this plan live](https://playground.archlang.uk/#z=1Vttbxs5kv6uX1GwcYhktzpqWXY8HmSBbOKMvTNjG7IDOxgEWbqbljhpkVqSiuw75L8fqkh2s1stJ7O3X07ATCS-FFnFqqdeSO_CzZzDFZN2zpVMYKoW_ATsnINWdiULBkwW9HuptBW5SuGdZmsJ7MFy7TpKJkFI-EcKZyn8Loqi5FbJpLdLtKd8wYQ0oB7gjcwFl5YWgX52_NN4kMBXVaZwfp7AezFL4ehVAks245CNXyW0dr3Qg5itNDcgrOntguWPFmbiKzcnvd3eLkC86wRYrpUxIKQRBQf_ySZjeODcwhEImc-5AYD-MoXsYDSoSKxZWdJ2YylUH8mZLp9gPHKE7FzkXzyNSU3DCwu6P1zM5hZyVa4WKBiJHMGDVtJ6aWvOgVmihNs3foGjAXHqBQVLLaQ1IFUlGZwtFZiclTwBo4B_5foJlJ1zDUb8NwdhcMsGCs3WQs5eGNCcFULO8LhoXgHq4SGSN7AZnh_uRhlOIsxeOjE6RTH8K5egec6Nwa2OvYzXouAJZBkUnC8HSB9HB67tnFkwueZcYvsC-gcV3UFCQ7m0msmcw32pUMjZ6DimTEJjOYdsRFvq7breB60WbikkwAdupF0rmGnOLEhBJ9_PjqsFvbb4dQulNPTHmdtLMIDebnWq_SyLePy54umwJkh6kUA2gfHLQ7_GkmmboKVotTaQHcDEd_V2XecgJYtBBQR_RrKpaSlcSg6nclYKM4cHpSwOPBhN0mNYLFJSj5uzU7j--PvvpzfTj45gUOKKplYrWZBYnIy8xYcjVNKdv1ppKASbKclKA0yjDJTEM1wsleTSJrDWwlou4UE5G10tl1yDJgX3JmTmxD1KcaUlD_ptxYKbn521CFwZxxPr99yuOZe93XpHTPPmyog6OS_AiEdHyXHaUhlhaNaclQ8JLITWSvPCSem387-fTm_OT6_dRKfraA5eVuEQ5qos1ZoXcP8E-Zwt7rn2yquWqLqKOFAra0gpmSx6uyRZISXXTkFzprXgxtu9mWshuQlsNkT_M0guyFrDWbntsaUh4S-XygjLazWtjrQUX3gFGBU9VGi1ms1jezZzVD9hgUEprC2RMJoo124tY5nQuH-aRGonuakQsSViPBmpbLxZL8IXiNIOTI0lJHeIVvAHtiotGKs0f4I5SeXEs7TgRAlRzc6FnOE2GLmYpPJEB-_QFjX_Kvga5owQUCv1kPbIFe1serQd-J8ewEriuSwWPYAlQzV9MyaT1kzYHjj0g-xkPBr1AKTSdg6FWkvqmvNiVSJramF6ACWfcVnQMMsN7MQ-se0H_10vmKIPTHdg5z0CWkXvhSHX13TS5NicW2t5vuDeHAq644h8WNuDJZvOiVSHnJPXgACD3_FVDqsCRjktZRFYIWcbngydlElhypnzQ8Ki4cUuq4lVhNhCh_12OQ7HuUP9CODbcc0O7FwEPXZrVObuRRkLHAWZeHjbbs61zjaNqrnBdKcHwPL8RtiSt9XX6VR8-qjkfsY7bnINO288oM8Rs2IHDf3JQTqBxaCpFImzKoK4ZiATo13Tryf-qJ0OLPyKyB65CfOvFdM8gbWwczRYJjQODWrkl-csn3uKcL9ySoPQtglsKdw4ZHV2yGQbd2ihDadeclYYRGMEZlZpqnpAR2HxeCpFcXruN1breK3UiInpTq8HsAvXfCkYCPklQRX2RvFVlCU7cR6GP8JXVq443PNcLbijuJ6rksOSldxanvYoNFxwF6Ds7B7eT44OjvwCw-Fw6J2usrXaBHUb_vsfIt-KApzXL5CR_iiB0SCFN6ScsZ45d5H4E0ADVGsZefT-_tPghKjHoIAOz7g5NRtWLZvRgDBg1MrOU8JSC-8B4LWHhsbHBRxxwEPKSyCOE6fnODGbjNND2IP38BLGYSKuVjvhky6M7EcoHdIAT_cS6U7PYR8tZI82GNFVK1vRdZjaAaYnsFMh7U5F-FcifAlDmKTjw5p0e8MoMCb9SuaLkEGCuF4g9haJ9Wmb018Hbe7dMZdC8njuixCblOyJa0_phg5g-isMYXru226pLcti9j11jKiAeVM-gTFJdk3-xucTgd93p1fbiIT5LwwUfGnnG3NvznADhxtTPXuEXx6HPCk_0dDOzb-07Y8jqeBEg9JAvcyV8YKZHELBZ5rzMP2snj59C3so5iHcwh7cDpy1vgmCfECg4BhLBw_ngJCcV-LERNlHFUUtmbHUVOKXpRLSm7uSwCRRZzp3ESZOH9ZT9co5ZFYqOXN2xeSMS5vCtXLYSpF0FEiXao1x1tJg1KctkSd_yiwsVvn8BK4vaPW3FxTJOS--ISHCaTnDpJLAKzo59ijQzTnS67nICf7DNmqVJmWDxcpYkhfmCyiFIC5ss4geZQm3dQqH1ANG_DJGDfXnsQ83sAc38BImvvv6Ak3hNnTT6f0yrg7OjyZ1-GXs57ylOR1DqxPfnHN7FbZxfRH0pWp6e9GCczyHk6YdJ3Cv1Rcu3UGEaKREnPsxOCezurycwmsYb9jVbpTCtsxpeg0OLn5FuLgkw_Bdd64rOyJy-9AngKohxaU0XBYG5mjlnXHMCx9fepofryMzukahXsMQV9qDu2vcE-kof7RcC8oeg577tWHBsIuVkCuZa245RfEA_bvrBD5eD8hQyH_h-OsBaFaIlcF1XA8t54ZWXT2Ab9EZUV4iYx0l_-Iz0q6Y7gcOichj8Etkklqdfejjw2X0iiF_lFUQHWXQiceUHKW7FsbVdPAkkD9h4J_5-p9oHlFajCv2B15S2yR8s1W2AP3bKyfRsysvYQN70D-7Qou4Grg-arq9gn0cVUv3LeRrIvOt5_6jLL3aFDPI82eNrLq4Y9uQsh7i83Z47BpLYvpso9FaWWY5_DT6gXn3XfO6hpf8oXOV8avtwzuIj19Fu6risntlrVp4zAylgmDELrzEY6iUCAN0PXQlFq9QXotcD66Os9JgYqJ4vf5MiPCXVKF97uHnPv4c1Cb2_LCWaqBSYOGEUvviNe1KSfD7YxYOR_-FgYSdE8S10PQv2OCPfYj8lEIIJevKF3uk3K02U-bck6_NYA51Asy591zovORhZh2_1Qm3j5ExMuTSVWMUll1zV5Yp9GrxwkQOwlVRMLdppU_B7fp6SpbBg_O7vrToK6hVGBrwv64hRTwlm0lX4qspTncoApsihB-nx-gXghuhtlt0wdPYhZzWaD9FtJ_CEEfsuWGTQcOLYFDi57vQpBktoACDj778DVMDF983sI5Cv89OJN-HvOlzmEeu4tR7knO3cXL8pOWdPUGxp23MizZIW_vsT7HaIsU-6GVGaTqu9oC85o_on8ewBwKGkGEkclgxXg16gtf1dkIP8Y1qIKwgXQyMo_xQyhX3S5XPa9YB-vkj7PthkwTyJ891_gjDZrNn2bdVo_afG-WX-dbhFlrnx0yloi3nsDnQS1Y_C-Bbp5XPI_nGsTGDlvjd5bZN27KcKyxQ_NsAn6ri_mx1HfFHr3xSiFmIS0N9OkS0PVhEyZlHDaxsJKEaX2c_GJDOmSwSTAFyDixSZRyMA4gw7tlyXUXmdx8qRDiLs62Nz25doabtvohS1CSuxWDcH8LID6MKV84RV87rQL25IOYf3CUxTwiR2p6E_uch5uOHLCT7mK4-w4Zj4J5hAcplgA0GqsTM77-Wn8tzfhiszp4DK_KwKJYh3H2IA7K7D7CP8hoMqkHZtkHZYNCgVzUn1bChG9YcMGoNGHk6374DbeWPQFv5FM7hfRsVac0SwaZ8GrTRMHQOo87_h4DYVpIasWxXzLx9-P3zSPXMxA6syo5_ZKZ9DuXi8iNVMXzA-iMFKqq4untsvH2BQoW6upBWEfm4rFzbYDfx6u4zhVuPrkLGFDAUW0t40GzBXXmzhUtU9g9VGKRzNz3xyMM89YpStIcF59YR0ULOKuicbgZN_TNy7gMKpN1XPHTiXhSvgyCXqnyaKRmHMLc-cxv4iGZa_XZxTP07jl6gX83zxKK0D4sBRHoQDJ9-0ehmdN-ecfehMYXw4qwBTc8MjJHHDSUU64ams83us0bnbejz-47ZPHO837aZ8e1300E1Dr83BXeWYE1wU2jDttBiOW4R23BDGg1RNjG9PbQlzg4H0BTlIFq27j7b7LyN-26boquzv00tiWXQZnhzXoPpYYOPanC3xrTEsTmhyfzQ89fYQiyAzgG3cX-HELyuBH472I1H3E3j9DnSs6ZuRZ0dOlZbYeTbv6tlkSF2TYtVp2GK0eAtmrZ9aKRQ3UtHAzo56hD47QaQVaUngJLd8xJ2pg4nd4JfouhxlE4GsMISAl6WtsoLrSvG_1B54Ty8U6Ks3YTnShiUt54qJa0rtgToyVN48FTdrRqDL-TGx4EMdtNSNJ0eOdC9VnCz7kL1FH0clSzmqiywmhBdnSaQVeScv0tw08L5UiJevX7yZQUzqF0oc56NSk_ubkgW0YMbH2a_xxLzaFyFfdT4d3gNr0ZRy8Ud5vuH6ThuQzf5k78v8yEFJj2mZPfGJRR4Y01i8m9xkHkstpNrx3LDkhddFzJVahBqEz9Xd5peiliBiy5RQjTh5bamZ3EUWuSlMvQ-sSqfYF5xOKGi-hAZG8LFNPThdYZvwoh4UnNHHL_F7ineP0atdxchXLjA64YLvKZw5Pfg_aCRcZAOf0aGv59uZF3pBvRvMgqUh56FBA9rH1zroKsbuQzd355fcty95CgWBVIbI7Ww8tivvHVU_eN7G0CpXnTWhBz5izu_6MV0ELXgAm7q9xZwx_KdmhOd_91FRPh95Bou7hAdW70e8C621Nobx86M_112pA_dI3VX5b0JkwEI_u_4GMPkaePdUftdRhI9ymg-N_J3pwQ_9BAnvFJyMOnuJbHYcILXW3j3jy93Dhul0vqh5tZnmr4jRj9vk1doqYcNULtCCPtjeDhKJwkMD44SGI6zFP95lY4ToP-5BuzDYZ-qdwe31zg3yw5xUDb-KaHXDcefmtc87gh8samfP7pMMzLzrsz36u1zia_LXGnMRtYbt3oFdE1Rzrt1TENL4wrBsV-7xc3V3R_ik0MUFMcf408B3b6Fu97zd6copVGCVn-YwKtPnrRuFR-w7U_fNqlY3VwQKf7x56d4WV0tW-_epbJ-Ot7_l1Q29w-OyIMU-Hh9cgzjlwcdLt6X4Ma1V3eZrPc5unqsGbx85MITn2UK690RvgUgpYc_8V69cnzxG0zaEFHvu1toumgxK00hCdb7DT6ApIepaE-VWk_9pfY-HGD-H2YumRUK09CAAj4Nhf7w8Ci4gQH0hxU-dzS4hPcKE168NxqPDtLRkUdzlHlVmhpmo7R7TpaN0ngGrr-V_qv08Kg5GOPBq2qZvzLzh3cUiP8VvhujSWwNoYYf2eQ4feXcQS32urEZB1-5g4ofmhViwaURSv7nbtI2H5ol21-lJrXSRUDvw6340t2EyDbc_KVw6bT8pLo7S-qwV1d6DP368SA9sgHLvvh7Vbx6ypWWXA-S9vs1fMNAt4_h6Zp7w0fvk3wI7R-rCun_BmLzzVyo17udV3-RQhS7_vbCJK5uxIukKvVrbiiMLMTCBQPTc_TJw7_13Rd8YGS4hZH7Q5idSNY7Ydr0EvYhGzn1IBqXRCBuxncgbVLHm6RqLTuiiUin3bRBh2Bup8EEPu0IS9cKO_zbZq_fb5voeDIioviakt7Lehei1Z88t52Pv2kAvaT4fP8EO290Pv-NydkOYfq33v8C)

The link carries the whole source in its fragment. Change `W` and all seven recesses widen
together.
