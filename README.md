# ArchLang Showcase

[<img src="plans/villa-rotonda/cover.png" alt="Villa La Rotonda, compiled from ArchLang source" width="100%">](plans/villa-rotonda/README.md)

<!-- canonical:start -->
**Floor plans as code. Your AI writes ArchLang; the compiler draws a precise, dimensioned plan and tells it what's wrong.**
<!-- canonical:end -->

Historic and original buildings, written as text and compiled, not drawn. Every drawing in this
repo is one [ArchLang](https://github.com/ChanMeng666/archlang) source file, from a 280-byte house
to a Palladian villa; change a line, recompile, get a new building.

▶ **Watch the film:** [ArchLang, from plan to 3D](https://youtu.be/oCg3tBTlVvI) (3:16): one text file becomes a dimensioned floor plan that checks itself, then a 3D preview.

<!-- doors:start -->
## Try it

Paste this to your coding agent (fill in the brief):

```text
1. Run: npx -y skills add ChanMeng666/archlang --yes
2. Run: npx -y @chanmeng666/archlang spec   (read it before writing anything)
3. Write my floor plan as plan.arch from this brief: <describe rooms, areas, adjacencies>
4. Run: npx -y @chanmeng666/archlang compile plan.arch -o plan.svg --json
   then describe plan.arch --json, validate plan.arch --strict --json (same prefix); fix, recompile
5. Run: npx -y @chanmeng666/archlang finish plan.arch, then compile again to export.
Starting from a photo or PDF? Read https://archlang.uk/from-an-image. To change one room without moving the others, use `impact --lock` (https://archlang.uk/edit-one-room).
```

Or add the server once: `claude mcp add --transport http archlang https://mcp.archlang.uk/mcp`

- **ChatGPT, no install:** [ArchLang app in ChatGPT](https://chatgpt.com/plugins/plugin_asdk_app_6acf8381cca08191bfb3eb7305fb6970)
- **claude.ai, no install:** add `https://mcp.archlang.uk/mcp` as a custom connector
- **VS Code:** [Marketplace](https://marketplace.visualstudio.com/items?itemName=ChanMeng.archlang) or [Open VSX](https://open-vsx.org/extension/ChanMeng/archlang)
- **Playground, in the browser:** https://playground.archlang.uk
<!-- doors:end -->

## The buildings

<!-- grid:start -->

<table>
<tr><td align="center" width="33%"><a href="plans/villa-rotonda/README.md"><img src="plans/villa-rotonda/cover.png" alt="Villa La Rotonda" width="100%"></a><br><sub>Villa La Rotonda</sub></td><td align="center" width="33%"><a href="plans/railroad-apartment/README.md"><img src="plans/railroad-apartment/cover.png" alt="Railroad Flat, Unit 3R" width="100%"></a><br><sub>Railroad Flat, Unit 3R</sub></td><td align="center" width="33%"><a href="plans/tweet-house/README.md"><img src="plans/tweet-house/cover.png" alt="The Tweet House" width="100%"></a><br><sub>The Tweet House</sub></td></tr>
</table>
<!-- grid:end -->

<!-- three-d:start -->

**Same source, plan and 3D preview.** The 3D preview is extruded from the same `.arch` file by the separate archlang-3d package, and checked against the plan. You can also download it as a validated GLB. [More at archlang.uk/3d](https://archlang.uk/3d)

<sub>3D preview: walls, openings, floors, stairs and furniture in flat colours; no pitched roofs yet, and no sections, elevations or BIM.</sub>
<!-- three-d:end -->

## Make your own

Ask your AI for a building you know, compile it, and send a PR. [CONTRIBUTING.md](CONTRIBUTING.md)
has the steps, and every plan's `README.md` shows the loop on a real building.

## Gallery

<!-- gallery:start -->

### Historic buildings

#### Villa La Rotonda: the Piano Nobile

<table>
<tr><td align="center" width="50%"><a href="plans/villa-rotonda/README.md"><img src="plans/villa-rotonda/plan-annotated.png" alt="Villa La Rotonda: the Piano Nobile, plan" width="100%"></a><br><sub>Plan</sub></td><td align="center" width="50%"><a href="plans/villa-rotonda/README.md"><img src="plans/villa-rotonda/plan-3d.poster.webp" alt="Villa La Rotonda: the Piano Nobile, 3D preview of the same source" width="100%"></a><br><sub>3D preview, same source</sub></td></tr>
</table>

[story](plans/villa-rotonda/README.md) · [source](plans/villa-rotonda/plan.arch) · [open in playground](https://playground.archlang.uk/#z=rVr_Txu5Ev89f8Uo0RNJs-SygcCVqk_iUU5Fanunwh1FVdVzdp3ED8fO2Q6BPvV_f5qxvesNoYXr8Qub3fHH4_F8tzvwh5CSwbFccCMKDSdsaVgGBZOSl9B-w-C9dlqVrH0Ex6o0nMFvTEpWCp3BhM9WCvLxweEALuYcloIpDUpPhORZqwOlYWsFbOq4AYffJVPVcFiuJlLYOS9BKDiDv1bMOaNBiokRUHIpd5gp5sJx51aGQTcfHw57GfxH62s4O0P8JZtxyJ8PWp1WhxgwWi_Aii_cxvkch6URytkMZ_lDFFw5oThMOXfQXQpeil4WGbWelpdHhAgg9WwmGCR_-QhuYW9IX61j6guDrmRmxnv0dQy3MDqgrwVDkSoNXbtgUvYA8hxuIR_TV6ZK4TR05_4T_h3AWpQ8A86sw--w5tb5iZhk0EXWjZ8H9obACqOtrZaerhWUhjWTEtxcFNeKW8st7ZDlwAyHHPKfRl4EeuWsKDnNh6_3_Wuh8C3KeD0XxRyEhfWcOViw61S2O5ZEboGVJayW4DQwmLKClRwODjwULgon15ZnNA2Opj1qdcAh6FRLqdcwNXqBHxcZMenmwtLGCDXDeTgrhZploLRLGTiiH0obNyd0q1f-STjR6kChFxwXCT_Xa_ZijqxM9cqA5eZGFBy3VBgLUyGlXzBSFNoobixIzm74AH5VvNVJVUlrB4FXUqK98SEsFkErX5_C-dXbt6cX76-8kUykLq6R3t4tFtwZUQCbIIcTjYzfcuvXiHztTrUs_QpJyYK0zUq1OsCkVrOtq5-yAlFI0Kh7YZgVDrSi1w0d8_QDONegaW1-wbTpRjjHFWhVoMgs_Om_dXt_egkuJSt46YXoxIJbmNyB4VPJCye0ioZEZBDHIpBaA3PQHWYw7D1EwonkHEkAYCGM0QZuH6C2FeB5Qn33EHWFTdRGOzSf_OdhZVC0pKU2ThSaW1JJUeKWF0xmYDX8GT52e3-iqLZLAnGFVgO4RG0SqPOSTx0E1XJ6CZLfcIkItF9zLmVWK6ZX5LCX6AZQ6MJZ_3WB2229pr05-8_p-4uz03OvZtbxpee60suS8yX-J3Xyno3QUCUM5zCVYjZ3qCclR-ajC5jwgq1QYIEC9c8G9UNW6MEGM99uUA0-GPp647hBB7AyCvQU1kKVaGNCJSaXOPGZuPGOZ_GC3k5WQpbeMyC2XQrDpHdy6CpkqwM3FNlQriujeAn7Yyj5zHBu0QqQ8bmQ8oV3NHZObi9asUUOeRYsa7UctCh2tX20rKPiEfxGMe8dxbw2_K8FsFKIvVi0AJZsyQ0c56RHhgnXArAFkxzyo3w4bEE1AX2Y83Ilg5G3ACSfcVUSkeMW2q-ScHovFj89gMJygMGzDe03pAxZCGhZFbo2YlEMWuRoSBfrXXW1W39M6H2BnuZBz9mG9jvtYjCOPosgvdfBYIAamsYI7yY3w172jfAA3Too9IKJbahtiBElX7o5qqmLljVotwBYUVwIJ_l9vciauVDYtLhbO9YvJmC84rYw0D4OWhcixMHBvXRltDc4gEUPmDfRtcClgNErVQImEpgWEKXPDXBXUBV94kCLYap2YlBouVqgZQRnQHjeb2gFnBW05MrZhCjxCz7jbBQQyX3EyB2ALOYBjtKxyNkAThEumPVcyxLdQB3TMlxTFao8q83NGLRbLYAOnPOlYCDU9RGp0Jzfwg2TK45eSi-C9q3nWnJYMsmd44MWkOPgns92ZzzZP9g7CHi7u7u7wd1qlyQofit2_-4fma-DXzBZe0l63fzrEPfNJILshPwGDj33Qw8O4JmHqYe6mEZkmNpwvzUo9PpXADkJ8-_dB6k1I_Opx5rd2TDs9MMFDssH441xHeC3jhuhDVlaID97F8hHG_QdQAveJH_1_ve3D5DHMLdj0wHv_SpyT973AD_BKAwozWqxExcjheJHdbgUdtMofGrrN98HSqa--H8ljJLUOCjxDVtJB13KmiS_oXAeXZJli-CXepQS8Btu7iLnndq1UZrrmJRHMEKh3kZPB-80WKcNv4M5p9haJ11HWz2S4QQdAl6MlzEcegWWQjkomMI0csGZXaH1x6DrQ64PemRxbMaEspgakqlYzJCZlF3P0BEcHhyOB-NeLTHvPY_SlLqQnJlNN5tBKAEaUWQQNvX1O3gJPwcNw83skx7hE040Z3La9N3C6QzYrSD3Qn6-3vGIeYkWsxWxgZlEM1rV5ZyTgwzvgvZZWJAebFOxuIpXuAr7l3Hd9_AM3sMurusZvH7XiwSX9wgukeCSBIrpPiUNALfortHwfoJRBieEhP_79P8cduNHor67T30ZqC83qb9ueDrKMb37NKQzIR2qV_cUvxddxhBeJnPSqxxebrBCju3s1SnS5vgFcyDaS1G-JL5qB1NFcRq_YPiaSZgYUVwHmXVPhxmcDnvQPc3Th7wXPuU9KKS2fEMKuHQfi7JGifND_r4Dxys314aXMckm1d0lZYuzCeW7IIXWphSKOW5RlQq9WGrFlauLFL9CFNiHt4kv7sPoIDykyh19J2VwO9ab3Jo8zqYRoXbz8LWa46o5R-VqvzWHz6UaMB9OHg0Tk8yU2ZodxPFaDQ__3QOqOTratPMdG4RA89BEUe_Wnz3JZwVLZpwgD19rH_K-qX3Q_fA2KBw-IKev3vXg63bc9RNwUW2vTnrQJcxL_2MTN3Se4Km4bwO_-LCJWfWrniCDk4h5Evls-X25wPDiVZkqtCImz-hIM5-IhWrCZ-w6_TnYYA0HbWWLEoGtngGaG4McNCRqWClWFt4TcWCbUk_0Q1G62CGIHgZLG8Qkp9WDW-hexWfJJlxC-5yGtQFgZbH65yUCNpArGUdklF5APkmQ8Rk_BeSTMKztkfV0KijDS1guMNlZank30yrdmLfJw3eFAc8grzczLguhw8yFMMVKUgpU7zSHUmtTtZfQt4bs2ef_MRfL4HlsLtYVAxUVR3HznY41aEAPW-F0UpNWQqyUZpBWVlxNhWQl90qErKGAytpmtILE4pmD5-SkUPrYGnRz8NmyxaoSE9jI1AagUFjLRMBUab4PGNewAVktLeVx_UOQXjMil6kCjvYHh-MAe_U2wI6C794GnOx4Iys9otZvdLdUmoa6MUa9jeSz7vdQ1a0oAAwq53_-AV5iJKnCRv3lCl4ir1u-YJo1QtbpFfHlbRlKYZBBv77zy8pBhGYWtQE_ZIjdh_PLYI_nl5ikBwGFARI3RM2SESnx-WXVxNrfNgOhJ4PyKH0cmrqhpCxhR8DQkVQ5etXiEA7snBlufdUe4rIgWU-F4b7jOeFuzTmVCAHarXWMg0KVeh1aZnGPcT5MiHCZJbfXsMIVpR1DP8xv1nRllHBYXdRT0mrz8SBq1uF4mMWMIK58PBzejodDdASJZdVopV5NJP-cLtzTDSbaOb1AD4hlyiivpjn9Bhquw_9FtLjcAfViI9pebQyez_3h8PbQ89mwrhq7mKOeeWxs0IQ9zWqw0Wgclr0_Ht7uj4ex1_z8W7gTra8xHZ5u4bkpg_0NESSApE_f6bx_t-9edd2_23OvOu7f7bcn3fZmZfKYbvfjc_RWHR_rBC-GyFhgUQ4Xq6zGj3vhMn1ZhcwQJY9pghAmqReXxsp7jNiUkTB33ku4Sn8gRcJIv_HyBxlZ14xgPuILyF78set_xFwhvmgkEHHIDzLCE0byZG7_ox8Z6TfmrCSScvdURjp0zE3qxkFxCQv-5Qv2vkvAAjn0c_F0eyax9ShBrhYcSgFWLw0ejEvh6oymxBNHNtE3lIFUCRrC47zSG8JJBif3WT2vU615KFNic4LasSFNwraETdLppEOBEimYMQKPrKBgFvvnS66Emg2SUptM6YF6Z2tS_VSz-HpvMvu0yZ6i-vcn215xfWOyx6v3_cn4U8X4eBXGycL24XzowbSCuHvMwXj4r5DZHIZMpUFua3L7CPJ1Tb5ukocwszmA1wP49gFNB1-fp_7tTsu3Wy6-A4CtTDiOKUsempT-_FOV2BFe0xlnSI9EPPSkrl9Gtua7rPElLAU3eLw7uaM2oSnmL8CKWzjTShThJMXCKO00e7tciLKUHCbsjubE45bQdBynrVOrg_PQBq45HsEgU9jt9OedvrMf5_HN6tiErjjfgdiarPtJ1SF10lB6UyXLD_VUvOR2UrHUvZkhtfW-0ZHxN0B2bPM8Ioz2TcE-7somAxtz06lbNfCEcv8c-lu4Do0gkg6EfnCoCy6wkXT1jVF4BI-HXtWQQkt4CR_RFvMDn83h8_Mqt8Nfe4PqR7_5I6XrB4RPmw0nFOvn9bZe55vLBzxU5OVq2Nt4kW9pECE-fwJ-fxO_vwW_YfpoA95hVMthLjTfvQuoa6f7A3kykG8f6EeuHNnEEqM1jo8XF1wQwrjmmrLsvWEoqrrnF5jL1_0Zf8rdjkXWcdQXQZESu8Ql3mygTtVao41jYyIG7WBsKOLGQUDmTxVYQAvg0QNgKL6jmjHZAj1tjqGjI8pysRniWfGlNwOrpSihFLYIJRfW9ZjnDweDg6qU9S5qSxD65aHuGEC30PKj-ESW4Q8RrkI0Ch920w8hIvlzlZSq_xBVmOhrWtomZTlfWq8xjW08v4g1YtzGfJ8esIgv9VptgykqmIDy92BCYgb9J8EkRVbtallsRd8vtBpE1DBJiq2qNNxOHrr42-qorfTUV08qtEA_Otysu_z5vtHK-V5eVsUWPJLZoRtnj47Y1TkhDrKOGWfj_ZB7ByIUjmfaa31xvRaWH3kqf_ckiyeJ8eSwbmyp0CZAVv3JEXMwJE9MJ0yNNCTtZ8VasIHGt6Hlj0fjDTS7DW30eDTbQFtvQ9t7PNo62e3Q9fkH0q9ks-luR2iAzumCl58mHizqtSLfllFzuG4pBWUFn8yk_WKvHS8InSqfqnEpsTPil5d0pSacEhXhBnCZnuehu0TfWF9gwVuMBFsK5Bgdbn2R0jOJ7PhmBt3nM-EcvtD-MssUHTgxheTxIPjyDE-CPz5P2z-fWt5he97IZ-8HD1wLqNpRogpb2ke8j8NPacd3vwqnjxqcP35wl0b3Ie9FiN04f_8HIfKtEOlZbCkWXFmh1T-llJX_8feo4o2eqvTIqkvP1W2uyt3F22Hkb16k11FKwRbccRP3-9ffMbMc_RxWRBnqa9SAIezixwzQ52aU6v76-0VUhRi794IelGIB3ZPXH8WnirS3-296g9JM3saGH3ZP66HVbISBQxtvCGNz6Nf67gsdy2y9IHNUb0x9Ba8UbKYV3n-ldgelHfHuUfWjuhqxP64v7TzzdyBGvZAa-HVjjb0_DhX9_phW7h9DS2F_XDFPMcvRdTsvuqXR_-WFu3_5ru3FgzdvPk_uoH1sivkbpmZtWvvX1v8B) · [3D replay](plans/villa-rotonda/plan-3d.replay.mp4) · [GLB](plans/villa-rotonda/plan.glb)

### Original plans

#### Railroad Flat, Unit 3R

<table>
<tr><td align="center" width="50%"><a href="plans/railroad-apartment/README.md"><img src="plans/railroad-apartment/plan-annotated.png" alt="Railroad Flat, Unit 3R, plan" width="100%"></a><br><sub>Plan</sub></td><td align="center" width="50%"><a href="plans/railroad-apartment/README.md"><img src="plans/railroad-apartment/plan-3d.poster.webp" alt="Railroad Flat, Unit 3R, 3D preview of the same source" width="100%"></a><br><sub>3D preview, same source</sub></td></tr>
</table>

[story](plans/railroad-apartment/README.md) · [source](plans/railroad-apartment/plan.arch) · [open in playground](https://playground.archlang.uk/#z=rVhLbyO5Eb7rVxTsw3qAHqElW2OPgwngRRIEyCKHyeaQk8FuVqsZU6RAVlvSBvvfgyqyXx7Jm2DHFzdbxY_1-OrBvoZ_OkNw-_URFARlbPBKQ2MVgXGg4KDsy8duv1xcL67hyYEPZmucsqCDOhi3Bd-AgkbtjDUqAJ32WIDzxGioLFgTScQCKK0DxriEn1t8e1RcXAO1CH_HA_zLhxcgdLhDR6D2KpA8HVofEYL3uwihc-AdQoWtcVq2emoxFGDNC8q6ViGKdgwdlHEFNMHv5LdIAZGAvKwqVb-wJD9bT8lWVrJj15gIt8t7OMLqYXkLO_CvGMBQBN8RBmhUjXEJP3pqwXq3ZY_ZCCogsOanvI6tCqjhYKjNpladsdq4bQSHRwLtfSggevDOnqZK3jgfqP0AKtsZUAW4ib7jl7Vy0HqrYWtVjEuOEeytcr0bFIFF9YpRtu6M1hZ7U8XzWoWXYsC2xrFNUZ0iRM-UqFCzx3vFnYeDcdofClBgzSuHNu5VjSLAP2t1smbbEgtUilrWt26R8YPvtu2I2fvZRLDq5DsC5eIBQwTekbTkiAty9Duklo9TIzeYYfYErdJL5qYyIbaqkZDVHS2uwbgcYlSRIBqN4mJ-82KobtEVstDGMbRY2vuiVdYmTbbIdE52C3sX1xKuKZ-UCWmH36OL48HDMcZdCEHOB6F1JGPt4vodelcd5awc2Ustp5c852g5ZJLWwceIcepx4cbV1z75_mIVFX0FuIL_LEA4H2G3WwBsg9GwKRcAe7XHAE9r2PvAuUQLgFgri7B6FAHhKHT7BUCLHH5Yfy5LkWpRdzYbuACwuEWnFwsAVdc_G7I40acRfbqsT5L5E8Y6wNWTZGF1ymmIFLAvTpMaUSEdEB3QwU_Tb-rjS759rzo89lxniGIMaqROn5jpEnoh6hAS5pECqzqnw2lMsT5EioZsnpO37ugMb2Fr-iyeMVc0mHOWWjQh0zVb_n-ydXnF8bmGj7__b4j7NXxlsyt_xBQD8hIbqNFRQGscZmWnacxKOU91y_46wrosy-Xy9q4sC4E8wf0nfrMqy7J85PIjvq25RkcwNGS7xmBeUUNs0VqIhHu2GoLvnAZDywWknUZ_Cc851nzkTVmUH4D_ovkFgU8-3j2UJVhVoYWrn0T0CqDjROs3Npb9TWZXYZghZ_9mZAb6MEVeT5D_lkSvEnK_sUe2OMNNLOg1Zp_0uOyx4_puxP0Hi15B1tg3janxHY2FJXtvT1vvGFs8_QFuJAbzxd1GFuv1N4vVWhbDU1blr8rabJ8cU5tQd1aR8e6yQpJbg6kZMJm6ZlPXo6k_KmrZ0nREv_GCC3Oi9rhs0hR3tZoEPYlm1Tsy1tDpEm6FGib6Jr-MIb_dTPRNpSHj9oVi5glh_Z9fMaTCNua0pNljemQO3kyqX9FXNC4TMj7k1zTJth9SklIbENPvH1jn27IsciljRCPB8Q5QdMhTDeotsvCqLDmT0sQjqqWSi0fCYHxgtAkMu5RbDkgZGmr3kICibp8zC4Bfk_nTGlGAitCowP_y-MZDDP4hVQ5uRZXvwg_CsIbbrmEBce_JO83q-o6kPm6DekXLURsqEAdtvdqUxf39pg_bSjJ1QoenLP0diybrEwdjL1XvYpiphlYxRr34tqovIEEZ_UU_c9U9cSQHDy-DNG6OI8dJDoykAsHBaGrhc1lClJnfuIMKepHiJi_0F5-L0BjFodhJGHOjIuCMPQv-Fk9qwgRvbHW5LP0G2Ghrn_ojVtovUKlZT41O75YWmx6Q6zIPnwjysvcC-Sw7O62vJNEanu_PnzopN5vNcG5-uyS_H0-em5LLyXlTUM8Apz55mEQv6Y36OxG2nzU49eWJVT0Yl_P4eQW1imli92N6i5GK4OGctlxuL8Gt34Vbn7X-LF5P0HkWVJ4ozWfr-3Pkut98i9T334Qkq5xN-fj1meMTv_tNvBpsOHvwwxmMng5vXFKhntixOgu3-lSW34UA0HTBGeoCN77hGaJvFKvZPMuT2irjIo3xkkzyTRORYMVdcJxXmBJmDO0MtvZNg_hMqrLSc25WXJ9X5dBWN5vyyMuLCPT6LDcMbspvlUpBm2p1CSVdGWd6lGVxe1vO-sTnNwhvTOnkug1zVXoiTh10t8n-uS_L46cedGyNI2h-9xyNe_kNUCmeF4Ei-VcE-F-0W31-D6gJhueDS0Azl9-9BZr7HONLopQ8jVgp476xLcVhPXWZSM6j0HI_5Qg-lGXxsLnf5ADebcoj-71RNZfNfOgFlMr7F75cNO9qJWNDYinPfnOl5niKWuqqCdrYk3oTV_3-3IKmu6NxM2_L7jm7L28_1G-DJdtzRen33872zwFU5Bv1JL1yYxP9U0KkN28C7LvKYupj49moLziRE_S4HnKdO9oUzbG5kWR6vYi2Kje_Z_vt6tJ2HpGCr3DuR9RS5KcxSKaUU5YOvVnuzBr31Ebp8VK64zgMMnldTNMuX3q5pTBeMfk6yTftcVXwN5RWpdFXm10E1ZEfruna7NInTbmtPHBZ_fjHfMGT1aD6XZpMpvIie1ZwAUDyrSfN-_vg_401XfwSJUL8hdk9Vye4egp1-5Ny2yu5BPy6-C8) · [GLB](plans/railroad-apartment/plan.glb)

#### One tweet = one house

<table>
<tr><td align="center" width="50%"><a href="plans/tweet-house/README.md"><img src="plans/tweet-house/plan.png" alt="One tweet = one house, plan" width="100%"></a><br><sub>Plan</sub></td><td align="center" width="50%"><a href="plans/tweet-house/README.md"><img src="plans/tweet-house/plan-3d.poster.webp" alt="One tweet = one house, 3D preview of the same source" width="100%"></a><br><sub>3D preview, same source</sub></td></tr>
</table>

[story](plans/tweet-house/README.md) · [source](plans/tweet-house/plan.arch) · [open in playground](https://playground.archlang.uk/#z=bc2xasNAEIThXk8xqEogmLNRmyZVirzEnm9lLdztitUqMjF-9yCCwUXq_xtmrqT9pzXub27WIOWdQPGS3tLrIj-MoV2HhkqZa_8l36KXvnvIvMuhPejpiX5w6buNal0wujXskwV8DXYxxyklzOQhIaY4pnSzmRWZY2NWEEgL8r2YOUxBh7AZFDizBjs2KTHh2LpNtNj2RyqP8V_JB5fL9JTG1VVidUbmAlFkkJ4nc-wvY12X6f4L) · [GLB](plans/tweet-house/plan.glb)

<!-- gallery:end -->

## Reproduce

```bash
npm install
npm run render <slug>      # plans/<slug>/plan.svg + plan.png
npm run permalink <slug>   # a playground.archlang.uk link with the source in the URL
npm run preview3d          # the 3D previews (needs an archlang checkout; heavy), then npm run gallery
```

More (annotations, social cards, link and door checks) in [CONTRIBUTING.md](CONTRIBUTING.md).

## Notice

The historic buildings are drawn after published, public-domain plans; they are illustrations, not
surveys. The full notice is in [LICENSE](LICENSE).
