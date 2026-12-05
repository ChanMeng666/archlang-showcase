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
543.55 m² of portico. The sheet's dimensions give 55.63 m across the rotunda and 73.14 m from
its back to the portico's front edge. An A2 portrait sheet at 1:200, with the room schedule, a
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

[Edit this plan live](https://playground.archlang.uk/#z=1Vttbxs5kv6uX1GwcYhkt3rUsuw4HmSBbOKMvTNjG7IDOxgEWbqbljhpkVqSiuw75L8fqkh2s1stJ7O3X87A7kbNYpFVrHrqhdxduJlzuGLSzrmSCUzVgp-AnXPQyq5kwYDJgn4vlbYiVym802wtgT1Yrt1AySQICf9I4SyF30VRlNwqmfR2ifeUL5iQBtQDvJG54NLSItDPjl-NBwl8VWUK5-cJvBezFI5eJrBkMw7Z-GVCa9cLPYjZSnMDwpreLlj-aGEmvnJz0tvt7QLEu06A5VoZA0IaUXDwf9lkDA-cWzgCIfM5NwDQX6aQHYwGFYs1K0vabqyF6k9ypssnGI8cIzsX-RfPY1Lz8MqC7j8uZnMLuSpXC1SMRIngQStpvbY158AsccLtG7_A0YAk9YqCpRbSGpCq0gzOlgpMzkqegFHAv3L9BMrOuQYj_puDMLhlA4VmayFnLwxozgohZ3hcNK8A9fAQ6RvYDM8Pd6MMJxVmPzk1OkMx_CuXoHnOjcGtjr2O16LgCWQZFJwvB8gfqYPUds4smFxzLvH7AvoHFd9BQqRcWs1kzuG-VKjkbHQccyalsZxDNqIt9Xbd6INWC7cUMuADR2nXCmaaMwtS0Mn3s-NqQW8tft1CKQ39ceb2Ehygt1udaj_LIhl_rmQ6rBmSXSSQTWD806FfY8m0TdBTtFobyA5g4od6u25wkJLHoAGCPyPZtLQULiWHUzkrhZnDg1IWCQ9Gk_QYFouUzOPm7BSuP_7---nN9KNjGIy44qnVShakFqcj7_HhCJV0569WGgrBZkqy0gDTqAMl8QwXSyW5tAmstbCWS3hQzkdXyyXXoMnAvQuZOUmPWlxpyYN9W7Hg5mfnLQJXRnoS_Z7bNeeyt1vviGneXBlRJ-cFGPHoODlJWyYjDM2as_IhgYXQWmleOC39dv730-nN-em1m-hsHd3B6yocwlyVpVrzAu6fIJ-zxT3X3njVEk1XkQRqZQ0ZJZNFb5c0K6Tk2hlozrQW3Hi_N3MtJDdBzIbqfwbJBXlrOCu3PbY0pPzlUhlheW2m1ZGW4guvAKPihwatVrN57M9mjuYnLDAohbUlMkYX5dqtZSwTGvdPk8jsJDcVIrZUjCcjlY0361X4AlHagamxhOQO0Qr-wFalBWOV5k8wJ62ceJEWnDghqtm5kDPcBqMQk1SR6OAd-qLmXwVfw5wRAmqlHtIehaKdzYi2A__TA1hJPJfFogewZGimb8bk0poJ2wOHfpCdjEejHoBU2s6hUGtJQ3NerEoUTS1MD6DkMy4LIrPcwE4cE9tx8N-NginGwHQHdt4joFX8XhgKfc0gTYHNhbVW5AvhzaGgO44ohrUjWLIZnMh0KDh5Cwgw-J1Y5bAqYJSzUhaBFUq2EckwSJkUppy5OCQsOl4csppYRYgtdNhvV-BwkjvUjwC-ndfswM5FsGO3RuXuXpWxwlGRiYe37e5c22zTqZobTHd6ACzPb4Qtedt8nU3Fp49G7me84ybXsPPGA_ocMSsO0NCfHKQTWAyaRpE4ryKIayYyMdo143rij9rZwMKviOJRmDD_WjHNE1gLO0eHZUIjaTAjvzxn-dxzhPuVMxqEtk1gS-HGIavzQybbuEMLbQT1krPCIBojMLPKUtUDBgqLx1MZirNzv7HaxmujRkxMd3o9gF245kvBQMgvCZqwd4qvoizZiYsw_BG-snLF4Z7nasEdx_VclRyWrOTW8rRHqeGCuwRlZ_fwfnJ0cOQXGA6HQx90la3NJpjb8N__I_atLMBF_QIF6Y8SGA1SeEPGGduZCxeJPwF0QLWWUUTv7z8NToh7DAoY8IybU4th1bKZDQgDRq3sPCUstfAeAF57aGj8uYQjTnjIeAnEceL0HCdmk3F6CHvwHn6CcZiIq9VB-KQLI_sRSocywPO9RL7Tc9hHD9mjDUZ81cpWfB2mdoDpCexUSLtTMf6VGF_CECbp-LBm3d4wKoxJv5L5ImTQIK4XmL1FZn3a5vTXQVt6d8ylkDye-yLkJiV74tpzuqEDmP4KQ5ie-2-39C3LYvE9d8yogHlXPoExaXZN8cbXE0Hed6dX25iE-S8MFHxp5xtzb85wA4cbU714hF8ehzwrP9HQzs2_tO2PI63gRIPaQLvMlfGKmRxCwWea8zD9rJ4-fQt7qOYh3MIe3A6ct74JinxAoOCYS4cI54CQglfi1ETVR5VFLZmx9KnEfyyVkN7dlQQmiTvTucswcfqwnqpXLiCzUsmZ8ysmZ1zaFK6Vw1bKpKNEulRrzLOWBrM-bYk9xVNmYbHK5ydwfUGrv72gTM5F8Q0NEU7LGRaVBF7RybFHgWHOsV7PRU7wH7ZRmzQZGyxWxpK-sF5ALQR14TeL6FGWcFuXcMg9YMQvY7RQfx77cAN7cAM_wcQPX1-gK9yGYTq9X8bVwXlqModfxn7OW5rTQVqd-Oac26uwjeuLYC_Vp7cXLTjHczhp-nEC91p94dIdRMhGSsS5H4NzcqvLyym8hvGGX-1GJWzLnabX4ODiV4SLS3IMP3TnhrIjYrcPfQKoGlJcScNlYWCOXt6Zx7zw-aXn-fE6cqNrVOo1DHGlPbi7xj2RjfJHy7Wg6jHYuV8bFgyHWAm5krnmllMWD9C_u07g4_WAHIXiF9JfD0CzQqwMruNGaDlHWg31AL5FZ0R1iYxtlOKLr0i7crofOCRij8kvsUlqc_apj0-XMSqG-lFWSXRUQSceU3LU7loY19PBk0D5hIF_5ut_ontEZTGu2B94TW3T8M1W3QL0b6-cRs-uvIYN7EH_7Ao94mrgxujT7RXsI1Wt3beQr4nNt577D1Xp1aaYQZk_axTV5R3bSMqaxNft8NhFS2r6bCNqrSyzHF6NfmDefde8LvKSP3SuMn65nbyD-fhltKsqL7tX1qqFx8zQKghO7NJLPIbKiDBB10PXYvEG5a3IjeDqOCsNLiaK1-vPhAh_yRTa5x5-7uPPQe1iz5O1TAONAhsnVNoXr2lXSoLfH7NwOPovTCTsnCCuhaZ_wQd_7I_YTymFULLufLFHqt1qN2UuPPneDNZQJ8BceM-FzkseZtb5W11w-xwZM0MuXTdGYds1d22ZQq8WL0wUIFwXBWubVvkUwq7vp2QZPLi461uLvoNapaEB_-seUiRTsll0Jb6b4myHMrApQvhxeoxxIYQR-naLIXgah5DTGu2niPZTGCLFniObDBpRBJMSP9-lJs1sARUYYvTlb1gauPy-gXWU-n12Kvk-5E2fwzwKFac-kpy7jVPgJyvvHAmGPW1jXrRB2tpnf4rVFin3wSgzStNxtQeUNX_E-DyGPRAwhAwzkcNK8IroCV7X2wkjJDeagbCCbDEIjvpDLVfSL1U-r0UH6OePsO_JJgnkT17q_BGGzc9eZP-totp_jsov860jLLTOj5nKRFvBYZPQa1Y_C-Bbp5XPI_nGsTGDnvjd5bZN27KcayxQ_tsAn6rj_mx3HfFHr3xRiFWIK0N9OUS8PVhExZlHDexsJKEbX1c_mJDOmSwSLAFyDiwyZSRGAmKMe7ZcV5n53YcKEc7iamvjb7fuUNN2X0QlahL3YjDvD2nkh1GFK-eIK-d1ot5cEOsP7oqYJ4RIbU_C-PMQ8_FDFop9LFefEcMJcM-wAeUqwIYAVWHm91_rz9U5PwxWZ8-BFUVYVMsQ7j7ECdndB9hHfQ0GFVG2jSgbDBr8qs9JRTZ0ZE2CUYtg5Pl8-w60lT8CbeVTOIf3bVSkNUsEm_Jp0EbDMDiMBv8fAmLbSGrEsl0583by--eR6pmJHViVHf_ITPscysXtR-pi-IT1RxpU1HF199h4-wKFCn11Ia0i9nFbufbBbubV3WcKtx5dhYw5YCq2lvCg2YK79mYLl6jtH7owyOdueuKRh3nuFadoDwvOrWOihZxV0DndTJr6ZxTcB5RIu3_ioZP0ongdFLlU5dNMyTiFufWV28BnNNPqt8tj6t9x9gL9ap5nFpV92Awg1oPg-PSLqJvZfXvG3YfGFMKLswY0PUMYI48jJRTrhqazzeGzxuBtGPP7jsU8c7LftoXx3--mg4oO_91U3FmCPcFNpQ3bSov1uEVtww1tNFTZxPQ2aUudHQGgqcpBtGw9fLY5eBuP3TZVV1d_m1YS66At8Oa8htDDhhwVcbfFtNSxOaEp_NDL19hCrIBOgtt4vEMJ3laCvB3ixhR307h8juysaVvRYIeN1V4YxfbvWlnkiF3TYtNpuGJEvMXStpNGBtW9dETQKVGHwm83gKxqPQGU7J6XsDN1OLkDK-wY4N1oq5vQulH8D3UTzsOzJCrSTXidhDl462VS0rpRS4BeOIX3TdVVqjH4IG58HNjgMC1F0-lNA11jhajq7k9PMaRRh2KuygKbB9FNaQJZxc6FtwQ3LVzoJObVYyffRTCDOmIyF8io0-SugmQRva_xWfV77CiPxlWWRx__Dq_h5Sj6cnGH5f1hOo6_YVR85a_HfAaBNY4p2b1x9QNeUJOa_NMbFB576xTJsbuw5EXX_UtVCYRWxM_VFabXIjbcojuTkDx4va3pFRxlEnmpDD1HrLolWEYcTqiHPkTBhnAxDWN4e-E_YQI8qaUjid_i8BSvG6OvdxchO7jA24ULvJVw7Pfg_aBRYJANf0aBv19dZF3VBfRvMsqLh16EBA9rH9zXQdcwShmGvz2_5Lh7yVGsCuQ2Rm5h5bFfeStV_eN7G0CtXnS2gBz7izu_6MV0EH3BBdzU7y3gjuU7LSY6_7uLiPH7KBJc3CEYtkY9vl1saa03jp0Z_7vsqBa6KXVXo70JkwEI_u_4GMPkaeOZUfsZRhK9wWi-LvJXpQQ_9O4mPEpyMOmuIbG3cIK3WXjVjw91Dhud0fpd5tZXmX4gRj_vk1foqYcNULtCCPtjeDhKJwkMD44SGI6zFP_nZTpOgP7LfcAxJPtUPTO4vca5WXaIRNn4VUKPGY4_NW913BH43lI_f3SFZeTmXYXu1dvn6lxXqBLNRpEbf_UG6D5FJe5WmoaVxg2BY792S5qruz_EJ4coqI4_xp8Cun0LV7vn705RS6MEvf4wgZefPGvd6jXgtz_9t0kl6uaCyPGPPz_Fy-pq2Xr3rnL10_G6v6QuuX9fRBGkwLfqk2MY_3TQEeJ9x21cR3VXuPqYo6u3mSHKRyE88UWlsD4c4dU_GT38idfoVeCLn1zShoh73106072KWWlKSbC9b_C9I71DRX-qzHrq77D34QDL_TBzyaxQWHUGFPBVJ_SHh0chDAygP6zwueODq2-vsL7Fa6Lx6CAdHXk0R51XnahhNkq752TZKI1n4Ppb-b9MD4-axKMEplfVMn9l5g_vKDD_K3I3qEltDaWGH9nkOH3pwkGt9vpjM-29cgcVvysrxIJLI5T8z12cbb4rS7Y_Qj1xCbFV_mFTZcdjlxqH_rP_Px64pgtdwXVdwKdw6Sz_pLo-S-pUWFe2Df36_SC9swHLvtAbn93qXi9XWnI9SNqvQfEpA11Chu_uKR89U0KPKcTCxWxqSY_SV-OD42M0Mvfz4Hh8dHwwGP6t3xqPpngaFNpwC6PAdXoJ-5CN3CET_SUxij_j4432vNowjogKJ7U_bUxy_NGaR22rGv5tc9Rvp2aDbxrp1apHdq3-5LntfIJNBPSe4fP9E-y80fn8NyZnOwS133r_Cw)

The link carries the whole source in its fragment. Change `W` and all seven recesses widen
together.
