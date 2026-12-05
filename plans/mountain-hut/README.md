# Mountain Hut

**A two-storey refuge for thirty-two walkers on an alpine col. An original design: boots stay at
the door, every bunk room faces the valley, and the stair is written once on each storey with the
same id, so the two storeys share one shaft.**

![Mountain Hut, ground floor](plan.png)

The upper floor is [plan.L2.png](plan.L2.png); [plan.L1.png](plan.L1.png) is the ground floor
again, under its storey name.

## The brief

> A staffed mountain hut on a col, the slope rising to the north. Thirty-two bunks for walkers in
> four rooms, a dining room that seats everyone at once, a kitchen, a room for the warden, WCs and
> showers. Walkers arrive wet: boots and wet gear must not get past the entrance. The dining room
> and the bunk rooms look south over the valley.

It is not a real hut, and it does not follow one.

## Design decisions

- **Dug into the slope.** The uphill (north) strip, 4.2 m deep on both storeys, holds the entrance
  and every service room: drying room, boot room, stair, WCs and kitchen below; linen, washroom,
  WCs and store above. Everything people sit or sleep in faces south.
- **Boots stay at the door.** Walkers come in through the boot room, with a bench, a shoe cabinet
  and a coat rack, and hang wet gear in the drying room beside it, warmed by two radiators, and
  then step into the stair hall. (`lint` names the boot-room door the main entrance, on the
  basis of the street side the `site` block declares.)
- **One dining room for everyone.** 71.34 m², five long tables of eight, a fireplace on the west
  wall and two sliding doors onto the deck. The warden's room, with its own shower room, opens off
  it beside the kitchen, which has a service door to the supply yard.
- **Four bunk rooms of eight.** Each is 3.75 x 4.6 m to wall centrelines with four bunk beds and a
  south window, off one landing that runs the width of the house.

## What the source shows

The frame's dimension chains are the same on both storeys, so they are a component, written once
and called on each storey with how far out the north chain stands:

```arch
component frame_dims(n) {
  for i in 0..5 {
    dim (XS[i + 1], -150)->(XS[i], -150) offset n
  }
  dim (LEN + 150, -150)->(-150, -150) offset n + 800
  ...
}
```

The stair is a block of two flights and a half landing. The ground floor writes it `dir up`, the
upper floor writes the same pieces with the same id `dir down`, and `describe` reports one stair
joining levels 1 and 2. The upper floor cuts a railed void over it:

```arch
stair id=st dir up width 1000 {
  flight  at (SX, 1150)        size 1000x1750
  landing at (SX, 150)         size 2000x1000
  flight  at (SX + 1000, 1150) size 1000x1750
}
```

```arch
void id=v_stair polygon (SX, 150) (SX + 2000, 150) (SX + 2000, 2900) (SX + 1000, 2900) (SX, 2900) rail 1 3
```

The sixteen bunk beds are one loop over the four rooms:

```arch
for i in 0..4 {
  let x = i * 3750
  furniture bunk_bed at (x + 200, 5550)  size 900x2000
  furniture bunk_bed at (x + 200, 7650)  size 900x2000
  furniture bunk_bed at (x + 2650, 5550) size 900x2000
  furniture bunk_bed at (x + 2650, 7650) size 900x2000
}
```

## By the numbers

Under `@chanmeng666/archlang` 1.71.0 (`describe --json`, [describe.json](describe.json)): two
levels, 19 rooms, 300 m² to wall centrelines (150 m² a storey). The ground floor has 9 rooms, 12
doors and 11 windows, 138.54 m² net, at a storey height of 3000; the upper floor has 10 rooms, 9
doors and 10 windows, 136.91 m² net, at 2800. 52.64 m² of porch, path, supply yard and deck. The
main entrance is `d_entry`, the boot-room door. 16 bunk beds and 5 dining tables. An A3 landscape
sheet at 1:100 per storey, each with its room schedule and a legend.

`validate --strict` and `lint` are both clean ([lint.txt](lint.txt), [lint.json](lint.json)). The
lint coverage line says what it did not check:

```
  lint coverage: skipped door checks on level 2 (the storey has no way in).
```

The upper floor is reached by the stair, not by a door from outside, so the door-approach checks
have no entrance to start from there.

The 3D preview beside the plan comes from the same file: both storeys, stacked.

## Reproduce it

```bash
npm install
npm run render mountain-hut      # plan.svg + plan.png, plan.L1.* and plan.L2.*
npm run overlay mountain-hut     # plan-annotated.svg + .png
npx -y @chanmeng666/archlang validate plans/mountain-hut/plan.arch --strict --json
npx -y @chanmeng666/archlang lint     plans/mountain-hut/plan.arch --json > plans/mountain-hut/lint.json
npx -y @chanmeng666/archlang describe plans/mountain-hut/plan.arch --json > plans/mountain-hut/describe.json
```

## Open it in the playground

[Edit this plan live](https://playground.archlang.uk/#z=1Vpbb-M2Fn73rzhwHjrZOoEkW7kVWaCXaQtstzOYmWKmKIqAlmiLG1kUSCpOupj_vjiHpETJsp20fdk8JLHM8x3y3Hj4USfwb9lUhokKfmzMDTAwW3mmjVT8CRRfNWsOK6nAFEKZpzOzlbBl5T1XGmQFrAJW1qLikMnyfHIyOYGvK5BKrEXFSsi5FutqBpU0wEBxVkLRmHP4UHDQpaw5KKG5BiPBFBwqqUwxA20_FY0BoSFv1iAqI0GYm8kJfcMro1iVcWBVTg80Vw8i46Ck3GjQwuDc8IumLkRZghY5n7Wjc1GJak2D6Rl_4OoJlk11PzmxT1cs46BlYwqQD1xZKZ7dtxAPrCz5k10wLmatZFPlsCqlVDjpumRVxXOwj2XFQTUlB7mCjbd20Rh9A0spjQZt2BMwY_VIqc7ho7Xx5AQyueEgcDlKNuuCxqAUzXQGBavWsOUG1pwpO45Drp7aFS45rh6EaQ1QgTa8npxYs5L9DBMKClaWs1ELdWOaGp215Ll14papnFdfaDtU1rzSIFcrFJichDAzqPij8Y6-FyYreGXt971sFFnfua-pSZUGXXJeB4E3Ay7WBYEwp7CCVSu95LmeAStLdB_qJQeeY0jClunCTgMD-OO3OBBKUfGqWyQDinow7J4Pgwc9R0ZgGw4lq3JRrc8n6GWYhvkzhf9OAJpKGA2bzQRgrUQOaTQBqFnNFXw9J3GdsZpPAHTGSg7xTRzhEIp_aGr6ouA5hgzZZAJQ8jWv8gl-JQwnNQDaKM6NlaMHBd8IXRdc8fbhZ5Q5gbO_-EPLXym24QT3jTSFtdeTBl0wxSnK4_Q8gkeIo_MINrCUj-isLfokw6TlaHJ9A_Mogs0GZGO4oq_1DGJ6RuA1U0YYIStto8w7wihRw6uf37z78CPknNenUMgy17s1oVcPvqLvFdeGwDG3tY8NtKuBn17_DAC3EKcR-QGffff6rX0Wdc-s5ltYJO2j158-0LB5--Tt1-8-OEFr-Q8-eW4o-FYlBjGmCWj-wCtYS1GttQvBgpUrH2AziBdUIBWNZkvZGEjiBZrOlmTrizkZ25Ug6xNXYjFaa8FxweihXLFthUmzDLzn6-0TeCfqgq2Mt837T3ALaZoGi6Eo-EJDLja80uimWZccA_Qb2CphDEe1GZ9BhoUTKyJwlhWwFaaAQm5hxRTh4xLbrQCyAvNKG8wYeJWVWOJcJtZSZYUv82H5PbVrJ1ENqqncIIIPU9oXti3XZgZbSpoATGgghV911R8rg402Gz7wGtdQCm1Qj_YL4IqCbBbE8Sx47i376T3cwm9ncRrNIImiaAZpir-vY_wdR9f0J43T6Hcn8WsgQbGIw9z3mdzUsuKVse65y8VGv6pOXaHAcBG4O0Tn56l7BuhAePXp_W8CvoT49xkg8unZP-mR_4jlXGONIZnPk1YOk-ZLoLl4ubPuUysGX8IV5UZ_Ekl_ElbyV9TbAf3qZ9aiXTukYBpnIzPA3KWptYLxJUm6Wnj7137gh3dvfvn5O_j-pzdv3pFrHngJMUx_CMJwCoXdreZRFLnF0lYj8lt1l6snWjwz8CqaQXQK7Y8Wf3CKh0csMwAlW_ISpt91W_oUGmyaGiNKYZ5c02FEyQdKqEtwSmyAtXpIyTwdKvnG9xVTAKsEy6pXoY2shjqwZ_A6bPgOdFwMdbxve42p00EYmVBZUzLMlnZFmyVXA33bLG4NZxOlry--iqLHJA70ffx22hmX9G2z_TbbZskAH8FO_zZ81_kQvktxvwDCX8RDe_3LSkw7fI-xV4nru3x0UakIlcTJPIoe06soaqOr69RcdDmMQ65YMlM4UxFip8nG8CWaquf6Qm65mgamIoj9zqDusqfhYmG90WnACOucQRI9DTy3LX24ENJDfQeslNy4xpM_Gq6EVLSpt7WbNvSJa7cwdEV-qw3kthneitwU1CS0Bc1u8HbW7z_NIKZC1AtSzO74Mo2chNvvO4lAIKgHcRRFozqw2FF-W1UjOj7bBdg2kI4Y-gYrsTtzBOeJ8JjRHQt84x4eDBDK1mE69OS3-Z2tFrICW3zOjaxRBfZ-2Oh1ttJbhBEVeniAYUvjkpst5x6I9mpbNZmB5DqKrN-0Yco43KsA1kg7egBtC-IoNC2SGZin6Qj29RAbJQfgtjJ14BaRwPErZiCOxrB35r3N4h3oZD908iLoZABt63cum2XJxzU4l6PdF2N2j3cNTxIDRffC9NbgYUlHUBV7sbJjdzdwaB-m8r3Yrogw6h5curuHFJ_7TEUjhop00VuEx7aKqJgxAxeBHnx2XvLVfpfgiIEaPL6ATSN_UlaU7xigo064PpJTPLuPYV2yP3h-p0tB1UZ2pjpfSmPwGGyopu7io-tHMJPnYV7txwzL0lZUudzqG9CboOQQTzRDGe4fWfalK0BWEDKm-QY7YDsL9RT4F32isfWPE7eSUaGwal2NTfqyL70SjzzHzyS9zeJAZdqqTA-p9B52WuP5WCbboklg8XPA2nCJ53vD5Tiac2QQvvHi0Pp3HJ-OOj6-ehFIjJMcQTnoSJfg1g7too-Od1rHNRhRUj_tJCi1QwUXPYf3NtyAj8Ni0e63XQyvGlUJ0ygOiuWCGamArfEIa1wskxf8ccaqolbONga4mXdb3lEwO-3uVBX2DPvBlrzKigCJsqU3r7SFor7fQ7XbZYelC8nvMrYUFTdDSOeF4OzmuqAF9nvpftBMMnOnGBK1fcTeel0y_cExRR_T3iRDr338Vo_5Z5sF6JjyffC5x_P7eGA_prHn6glj2nvRZL_oQGnSV3rVCSZHdSZD-yahdGgAV01uLIHGqjX3hIulZ7YtYaxFdQ9NlTuunDNtfNaMWHClRL7mwaTCGuhmtfA-wh7_0s8w3P9DtzfUNBwEpMLa5czFYUht5MORGSbtFK-P45H17gop85eApn_DuuctItbRY_OsGbXwu4hhmif98nME0j29oxjZBd7Nnq4WHUHOhS6Q2R81QQ83iYdIvfLcnWpuYCUeOJSyWoNhy5LrmWUqNWcGB1lSpwvqUWItnCJC3xGUJRWiCL4EAf8APBrPIJ1HvSNb0hbNoI3-PEwgoXhd4iVVUNaDzdpbMx7BCkqDlPe64OVqF6WfiGFNb8uvg-w1cLYdHsn4Jc9difEdc1ZIBbYQnVlXrcpGF13sJ_6026GI_HZ1t825vgf6FVQ1u30_J0iDxr5DlquVyPgdksbK0g3zCJnEq8v2QO33Cne55CeyH1MT2-EG2LPB8VVf7yy6X_mDpsOts1tYe5I4UP2784gTv-yLh-7syPAbR7f3W3LLiY-35AEJjRF9aoFlY_wBYn1nIWv24KmP5NJSuRetzS3tkXY81VuUmY5goXnXiiERG0At0ja50jR6TK4cHdKTfcLTYzANotxnVIn9NDDwKZ48kdXUdfkEKDkyGbKLvS42nqAmnt7nOeb8Ix20PP3Gs_vp0HXCsYQX1zSdi3Y6FzacD4-fz4-Nl02J-7VdMlG3Z8GasdMficaelCWVz-KghOEWc3VY6iK19xuBrnnIboUldT5SUmuRVSILSio1MLamLi4s9lWHfeVCqC2kf9MlwC9v375-N7gDSGD6S43XvP0rgORq5ArA3j73LwAG3L-Ljp9w5LRlNPFmjeFbGQeoWYZERZ_3H1D-LWFqL8anz-FjkacEqGX5tJZVwPd3TLz7DzWcYlhFu59S8vur3n9uhAWkDy0zai1gCdLpy-8LGqLlhrcFAyo_YPKPEvgNkXHD64G_AGhfOhjeBwwuA9q7E6n49NlhsKS7EhdiqWPOfSRcptHjIqhp3_g3MCCeHqDOBxoSr2FOFdcpOaYheYGGuddwmUbP1zB_gYaF1xDHSbeIYxoWhzT8TRcMudxW_z9XDPj7QYocF_BwZ9fSFotWqQWzdWnnAVL7pz197RP_r2ICL1vnE-_GFb2jRe9Btbtc131ct80HbdAdd0vFzDK3bSnukc87VC0NOwJFlRdJq8s0IJt1jwPeYbVxwBHc5mV3CE3vEmEf4uDqwD47RIo3vQuEUdi2nI3SpztLp-FHIJfxcd8sjy13mTwD5NjilvNngMyPgSyeAbKYHOIqdRF46fp5PDNFbxiGeynxPh_b_ClWm_wa0NDRYRr6MCkfH-ZlB6OTF42ev2j04kWj40HW7zcyhsfAN72jWP8tR_f646z3bpWNLl5zZngOzDIY_lUl-8bTKGuxaHcVfMXoEW6pkZ53W0fQxjfV_R0e5XFPeLRFe0Yvh_kduXdwPy56efGnRC_SVu2fEr28GBf9PGAz_Duj9L6oLWwj3EbvnE_l3x7zjayfe8bfB3FY_Mg5aefs325DAe9vj03XHTnidqIh49RjIZoDrHdznPZu9vLeI8JDxfuY7-Y49d0c4r5H5A0ry5ErCltI-8vv33u0tG3XMRxFtQUzZIJb3m3eo0K7HfOZmL2Zzvts3g4qpYARpvSvGNdK_odnZvCas93i8HXSu-UTTL9WWfETq9ZTQvg8-R8)

The link carries the whole source in its fragment.
