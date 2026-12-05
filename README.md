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

[story](plans/villa-rotonda/README.md) · [source](plans/villa-rotonda/plan.arch) · [open in playground](https://playground.archlang.uk/#z=rVr_Txu5Ev89f8Uo6ImkWXLZQOBK1SfxKKcild4JuKOoqnrOrpP44dg52yHQp_7vTzO2d70htHA9fiG7a388nu8z9hb8IaRkcCTn3IhCwzFbGJZBwaTkJbTfMTjXTquStQ_hSJWGM_iNSclKoTMY8-lSQT7aP-jD5YzDQjClQemxkDxrbUFp2EoBmzhuwOF3yVQ1HRbLsRR2xksQCk7hryVzzmiQYmwElFzKbWaKmXDcuaVh0MlHB4NuBv_R-gZOTxF_waYc8pf91lZrC05uubkHo_UcrPjCYcylXoGwwEAt52NuYGGEcrwErcDNmENyHM9w9T9EwZUTisOEcwedheCl6B4SLoDU06lgkPzlQ7iD3QF9tY6pLww6kpkp79LXEdzBcJ--FgwZqzR07JxJ2QXIc7iDfERfmSqF09CZ-U_4tw8rUfIMOLMOv8OKW-cXYpJBBwk1fh3YHQArjLaWCL30HHbcb9SC0rBiUoKbieJGcWu5JTlZDsxwyCH_aeg3rJfOipLTevh6z78WCt8ip1czUcyQmStk3JzdcBsl6vi2JbZbYGUJywU4DQwmrGAlh_19D4Wb8kqitHEzWsnqpZu1tjwXBOIpKPScIznwc02dZ4gnoVoUSs1xi87vtg-_Kp7KUWvkmrBRCS3sjg5gPvfKcvn2BC6uz85OLs-vPVljqYsbHG_v53PujCiAjZGQsUZy77jNaLWJXpqdiZblIdFCUg_bN0uFu5FaTenb2k6RJYiCn0gZwjQrnFdJ3hS6H9-HCw1a8dYWFNoobkgKRjjHFWhV8Az39qf_1un-mdH8hWQFL4lYcGLOLYzvwfCJ5IUTWkXNpmEQ5yKQWgFz0BlkMOg-NoTTkAscAgBzYYw2cPfIaFsBXiSj7x8bXWHTaKMdijr_eVBpOG1poY0TBSoAKrIoUegFkxlYDX-Gj53un8iqzZxAXKFVH65Qn4VtbYHkE4eLoxycXoDkt1wiAslrxqX0oiMkr7JBlmiXyHThrP86R3Fbr2nvTv9zcn55enLh1cw6vvBUV3pZcr7A_6RO3tUQGqqE4RwmUkxnDvWk5Eh8tMkxL9gSGRZGoP7ZoH5ICv2wld0RZZabW1EgGUyYNToYumDjuGltgVsaBXoCK6FKbqwnJooqMcKpuPWeYP6K3o6XQpZCTbc9tl0Iw6T3OmA4k60tuKWAg3xdGsVL2BtByaeGc4tWgITPhJQIh8Y4Iz8UrdgihTwLlrVc9FsUUto-iNXB6hB-o1D0nkJRG_7XAlgqxJ7PWwALtuAGjnLSI8OEawHYgkkO-WE-GLSgWoA-zHi5lMHIWwCST7kqaZDjFtpvkij3IEQ-P67Boo8xrQ3t8xjLPDMTf7shaL1CJ0Fub5PTa0P7ai0UkJIhZskXbobCdg39rFxrjJhh9X67BcCK4lI4yR-yPmtmAYEvkSHb1oMEjDfcFgbaR0GwwQnv7z8IyMPd_j7Mu8C8FawEOlYweqlKwOCJoZBG-niIdozS9sGSdspU7Seg0HI5R-UL9kZ4futaAWcF8aOy5-CIf8HfuJoFyRlZ6MToeWK4FmMfPtaU9eEE4YLlzLQs0dLqsJHhnqpo4Eltmmm_3WoBbMEFXwgGQt0ckqhn_A5umVxipoNR0zuQ1UxLDgsmuXO83wKyTe7pbG-Nxnv7u_sBb2dnZyd4NO2ySh2CKHb-7h9ZiINfMEF5TfrX_Nsi6puRmvSZTBOnXvip-_vwwsPUU12M1BkmCdyLBplePwWQ47D-7kOQWjMyH91X7N6GaScfLnFa3h-tzdsCfue4EdpQUhWGn74Pw4dr47cALWd9-Jvz388eGR4jybZNJ5z7XeR-eM8D_ATDMKE0y_l23IwUih_WEUnYdaPw6ZwXvo9FTH3x_0oYJulgUOJbtpQOOpSYSH5LETO6AsvmwR90Kepyyr4D5UneRYm2Y1IewhCZehc9UqBAG34fg-wueFtaC1KFFPMxqrLFXJBJ2ZlxjHeHcLB_MOqPuvWOfFg-TJPHQnJm1lOxDEJa2ki4-oHpb9_Da_g5aAAyu0dyxl-40IzJSTO_E05nwO4EmT-l3LVEIuYVavRGxAYmJX4eknZ1NePkwMK7oB0W5iSnTSoQd_EGd2H_Mq5zDi_gHHZwXy_g7ftuHHD1YMAVDrgihmLGS3ET4A7dKRrGTzDM4JiQ8H-P_l_ATvxIo-8fjr4Ko6_WR39d80SUZnn3ZoSaZjEjqHf3HL8UTXoAr5M16VUOr9dIIcdz-uYEx-b4BdMAkqUoXxNdtQOooijNnzN8zSSMjShuAs86J4MMTgZd6Jzk6Y-8Gz7lXSiktnyNC7h1HyuyRpb_Q_54C46WbqYNL2OeSaq7Q8oWVxPK1-eF1qYUijluUZUKPV9oxZWr83S_Q2TYh7PEV_ZguB9-pModfRuVydvWm9yKPMK6EaF28_C1WuO6uUblCr-1hq-3GjAfjp8ME2v2lNiaHMTxWg2P_z0Aqik6XLfzbRuYQOvQQlHvVp_9kM8KFsw4QR641j6kfV37oPPhLCgc_kBK37zvwtfNuKtn4KLaXh93oUOYV_5hHTd0Q-C5uGeBXvyxjln1UJ7Bg-OIeRzpbHm5XGJZ4VWZipQiZr7oSDOfKIW2jG-e6PSxv0YaTtpIFgXqjZ4BmoJBChocNawUSwvnNDiQTakh-qHIXSySo4ehblfnwxk5rS7cQec6_pZszCW0L2haGwCWmPiPeYmADeSKxxEZuReQjxNk_I2fAvJxmNb2yHoyEZSBJSQXmIwstLyfapUK5iz58V1mwAvIa2HGbSF0WLkQplhKSlFqSWOTSJuqw4K-NWS3Pj-PuVIGL2PDq87oKek_jMJ3OniXLKAHUThdWXlWN_sqpemnlQ9XEyFZyb0SIWnIoLK2Ga0gsXjm4CU5KeQ-NsHcDHw2a1cCa3xVEbUGKBTWGhEwVZrvA8Y9rEFWW0tpXP0QpNeMSGWqgMO9_sEowF6fBdhh8N2bgBOJN5LHQ2pHRndLpWOo62LUq5oe6y2PzPcjMQD0K-d_8QFeYySpwkb95RpeI60bvmCaNUTS6RXR5W0ZSmGQQL-_i6vKQYR-DnXCPmSI3YOLq2CPF1eYRAcGhQkSBaKmyYx08MVV1cfZ27QCoSeT8sh9nJq6oaRsYIfA0JEAmzKhrM9FvV90YGfMcOur6hCXBfF6Igz3Tb8xdyvOqZYI0G6lYxwUqtSr0DWKMsb1MCHCbZbc3sASd5Q2zfw0L6zJ0ijhloYnS9Ju81E_atbBaJDFjCDufDQY3I0GA3QEiWXVaKVejiX_nG7cj-uPtXN6jh4Qy5RhXi1z8g003If_i2hxu31qR0a03doYPJ17g8HdgaezYV01djFDPfPY2EAJMs1qsOFwFLa9Nxrc7Y0Gsd368lu4Y61vMB2ebKC5yYO9NRYkgKRP32k-f7f1XDWev9t2rprO3205Jw3nZmXylIbv03P0Vh0f6wQvhshYYFEOF6usxsODcJm-rEJmiJJHtEAIk9QrS2PlA0JsSkhYO-8mVKUPOCIhpNd4-YOErGpCMB_xBWQ3Puz4h5grxBeNBCJO-UFCeEJInqztH3qRkF5jzYojKXXPJWSLDmBJ3TgoLmHOv3zRGfASsEAO_VY8d51KbA1KkMs5h1KA1QuDR7ZSuDqjKfFsjY31LWUgVYKG8Liu9IZwnMHxQ1Iv6lRrFsqU2JygdmlIk7AtYZN0OulQIEcKZozA1jMUzGJfecGVUNN-UmqTKT1S72xMqp9rFl8fLGaft9hzVP_hYpsrrm8s9nT1frgYfy4bn67CuFgQH66HHkwriNJjDkaDf4XM5iBkKo3hth5unzB8VQ9fNYeHMLM-gdcT-OYJTQdfHyn-7U7Lt1suvgOgFe_DUUxZ8tCk9EeAqsSO7YqO-UJ6JOK5H3X9MrI1Qq9ewkJwgyec43tqE5pi9gqsuINTrUQRTjosDNNOsLfLuShLyWHM7mlNPA4JTcdR2jq1OjgPbeCG4xEJEoXdTn_k5zvvcR3fTI5N4orybYitybqfVJ3TJg2ld1Wy_FhPxXNuO2VL3ZsZUFvvGx0Zfyth2zbPC8Js3xTsoVTWCVhbm47MqonHlPvn0NtAdWgEEXcg9INDXXCJjaTrb8zCU2g8lKqmFFrCa_iItpjv-2wOf7-scjt82u1XD73mQzquFxA-rTeckK2fV5t6ne-uHvFQkZbrQXftRb6hQYT4_Bn4vXX83gb8humjDXiHUW2HudB89y6grp0eTuTJRL55op-5dGQTC4zWOD-e3bvAhFFNNWXZu4NQVHUuLjGXr_sz72hmOxZZR1Ff6PISdYlLPNynTtVKo41jYyIG7WBsyOLGQUDmTxVYQAvg0QNgKL6nmjERgZ4059DRDmW52AzxpPjSm4HVUpRQCluEkgvreszzB_3-flXKehe1IQj98lh3DKBTaPlRfCLL8IcI1yEahQ876YcQkfy5Sjqq99iosNDXtLRNynK-sF5jGmK8uIw1YhRjvkc_sIgv9UptgikqmIDy92BCYga9Z8EkRVbtallsRT8stBqDqGGSFFtVabh5eOjib6qjNo6nvnpSoYXxw4P1usufvxutnO_lZVVswSOZbbp09eSIXZ0T4iTrmHE23vh5cCBC4XiqvdYXNyth-aEf5e_mZfEkMZ4c1o0tFdoESKo_OWIOBuSJ6YSpkYak_axYCzbQ-Ca0_OlovIFmN6ENn45mG2irTWi7T0dbJdIOXZ9_IP1KhE13L0IDdEZ3nPwy8WBRrxT5toyaw3VLKSgr-GQm7Rd77XhF6FT5VI1LiZ0Rv72kKzXmlKgI14er9DwP3SX6xvqCCV7kI9hSIMXocOu7hJ5IJMc3M-hKmwnH5YX2l00m6MCJKBweD4KvTvEk-OPLtP3zqeUdtqeNfPZe8MA1gyqJ0qgg0h7ifRx8Sju-e1U4fdLk_OmTOzS7B3k3QuzE9Xs_CJFvhEjPYksx58oKrf4ppaz8j7_nFG_cVKVHVl3Era9iRXfnnXa4qfAqvS5SCjbnjpso719_x8xy-HPYEWWob1EDBrCDHzNAn5tRqvvr75dRFWLs3g16UIo5dI7ffhSfqqHdnX_TG-Rm8jY2_LB7Wk-tViMMnNp4QxjrU7_Wd1PoWGbjBZZDmHNml6a-l1YKNtUK739Sr4NyjngxqHqo7kXsjeobNS_8BYhhN-QFftNYYO-NQjm_N6Jt-5-hn7A3qiingOXoLpzn28Lo__LCPbwZ1_a8wWsxn8f30D4yxewdU9M2bfxr6_8) · [3D replay](plans/villa-rotonda/plan-3d.replay.mp4) · [GLB](plans/villa-rotonda/plan.glb)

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
