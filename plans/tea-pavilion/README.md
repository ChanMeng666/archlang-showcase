# Tea Pavilion

**A garden tea pavilion on a walled town lot. An original design: a 4 x 4 m tea room and the three
small rooms that serve it, and a garden planned round the guests' approach and the view of the
pond from the floor.**

![Tea Pavilion](plan.png)

## The brief

> A pavilion for tea in a town garden, 20 x 14 m, the street to the north. One tea room for a host
> and a few guests, a preparation room for the host, a vestibule where shoes come off, and a WC.
> Guests wait in the garden before they are called in. The tea room looks onto water.

It is not a real pavilion, and it does not follow one.

## Design decisions

- **The approach.** Guests come in at the gate from the street, wait on a bench inside it,
  and cross the moss on stepping stones to the vestibule on the north side. The way in turns twice.
- **A low window.** The tea room's south window is 2.4 m wide with its sill at 300 mm, the height
  of someone kneeling on the floor; it frames the pond.
- **The veranda.** The tea room opens east onto a deck that wraps its east and south sides, through
  a 3 m sliding glazed door. One roof polygon covers the rooms and the veranda.
- **The host's side.** The preparation room (a stove, a counter, a sink) has a sliding door into
  the tea room and a door out to a small paved yard, so the host never crosses the guests' way.
  The doors between the rooms slide, so none swings into a small room.

## What the source shows

The tea room is square, and the plan says so with one constant:

```arch
let TEA = 4000              # the tea room is square
room id=r_tea  at (TX, Y0)         size TEA x TEA label "Tea room"         uses living floor timber
```

The low window is one line:

```arch
window fixed on r_tea.bottom width 2400 sill 300
```

The roof is one polygon over the rooms and the veranda, drawn from the same constants:

```arch
roof polygon (X0 - 750, Y0 - 750) (TX + TEA + 1950, Y0 - 750) (TX + TEA + 1950, Y0 + TEA + 1950) (X0 - 750, Y0 + TEA + 1950)
```

The garden is six kinds of ground: a deck, water, raked gravel, moss (a `lawn`), paving and
planting beds.

## By the numbers

Under `@chanmeng666/archlang` 1.71.0 (`describe --json`, [describe.json](describe.json)): 4 rooms,
30 m² to wall centrelines and 25.76 m² net; the tea room is 16 m² (14.06 m² net). 6 doors and 5
windows. On a 280 m² lot, 151.71 m² of veranda, pond, gravel, moss, paving and planting. The main
entrance is `d_entry`, the vestibule door, on the street side. An A2 landscape sheet at 1:50, with
the room schedule and a legend.

`validate --strict` and `lint` are both clean ([lint.txt](lint.txt), [lint.json](lint.json)), and
lint reports no family it skipped.

The 3D preview beside the plan comes from the same file.

## Reproduce it

```bash
npm install
npm run render tea-pavilion      # plan.svg + plan.png
npm run overlay tea-pavilion     # plan-annotated.svg + .png
npx -y @chanmeng666/archlang validate plans/tea-pavilion/plan.arch --strict --json
npx -y @chanmeng666/archlang lint     plans/tea-pavilion/plan.arch --json > plans/tea-pavilion/lint.json
npx -y @chanmeng666/archlang describe plans/tea-pavilion/plan.arch --json > plans/tea-pavilion/describe.json
```

## Open it in the playground

[Edit this plan live](https://playground.archlang.uk/#z=rVhdb9s6En33rxgkD01R16D8lTgXWaC4KPZlFyjuBpsURWHQ0tjiRia1JGU5d9H_vpghJUtykhbY7UNqUpwzM2eGwyEv4R4lfJEHVSijb0HCTtoMNZRxCrbGgkc5BqNBQi2LAjPwptZQGD8ZXY4u4ZMGY9VOaVlAhk7t9Bi08SDBoixaqAnc5wibShWZ0jtQDtxeFgUBl5UtjcNbMBphDkeYw560ji7BGrMfg9QZbDBXOgPlwefI8w58Lj04tAcE5ccgobRYSis9mR5F4YDOq01VIMNIePh9Ag8k6HMcXUaTwZWoMwfKO3ClTJHsUo51ybK0RqY5y9PEQWEdfP9rhc47SM0eQWkIoLCTHmFrzZ5HzltEP4ZaKk-oNLdBneagtFNZNF1nkFrjXLRqTz-NBuexLIkv541GB94ECxqfxlDnaBFcbjDaYbbbwLVHySSAKVE7QOlIvzdAxB7QSp1JqHSGljEzxBJQHtCNI1OFqaFWOjM1OcfUmMrnnAawtXKPgaDS6GwMDj20rOaodrkHswVn9khxfdKIhdK7YFtunIfa2Cd3ImoYvBjyMdTK56ye8i4zxo4uQelIReul5Ow4LQJT-YavkNaTUVlIDRfdpL-A_4wAKk2S-_0IYGdVBgsxAihliRY-TaGQOnOpLHEE4FJZICS3vEIb63OoSp7PMaMk48wcARS4Q52N6JPyyFog5kKQ44kc98qVHMLT5MZUOpP2Ga7EGMR7uJoKIfo_k7kQNGx_jgB-kLJL-Pg__guxiPQw4h8cDHNEB7bSxClnQIraW4opuluYCQH7PXGOlj-7MSRhrpTWK4qqmzAvHh4FwB0sFkJA798l667RedjyHtyGHYT2oNIutR7uHwliJc4hwobopYbz0vpG8isrJ9IaqM-f4sRL1rQgVLH-XUmLUezz4z3ckd9Ee1iR3dl1nQLQPrh6FGP4Kt63cE79iZAshDhSDKGQGyzg4uH3i75WqBw6qFPYFpTEXhXYw0ftG3z4wHhRDeMTdA__n02luOjhU-ieowouLT0dtBM7PsAHxm10zIY-fBls3Iug40n5NEf9miNELCu5f3yBKArKkf9GJfcxDhd9ogp1oPLY6Nhv0FI8OANDaQlHBR49WmUsh63NSErRsGuoKHHxC6eQNWYL5hBLY4Boy38onWNYNvntQt0PSmPJCbVB6ozhOacJgIpSK5Bh-vTOAWY7bMS4StNCLrWTwNgWSlM874zmqH-E60WIC_96TwzCB-bqAySrX_jWnXg_wOx9O1UULqnuNlRTPvXeQS2f6WBoCzi7POafVN_fDWp7iD2BjSBUaJXdZeuQipQ69HPiDaceFReqJCrzOW1zcDW3DbqWNuvJ84YDVyjuKzboa8QIxkTylpSeQi1iRqzrlPUE9BuuBCdATsw3AWkFIc5OiB7lG5B83L0AGTZaD7NjJX19A5TKIgTieOXGeE_noGe-uhgFbv0JJFJpKn_GJSUkwK6Qf2K2bsxlDeSf5TN9GJyZaPYQ50loGFwT59g_bNURsxNSNDUATOdkkyoKLqatSCod7onzViqmxnTVp73jXTLtInhVeK4UjNCL-aJRSQX0NZ1D7latUPIToVMoprPXY9HHO1G4raxWvrJ4e3YCyWJPqYT70j__xj2qd7HU8JkswaXWFAXkUu8cyI05YOzkvNwUyA29pHJZo21i1OqD1GhnClyHtXInlXa-w77ZbqnN4yQN59lciCPFT8Ug9eDIpLW0_leQVkIcF6_gUHe7TuVGaexiUbmITJ8bNhXiOGsAUfu-YWkHpk5DUBqMWeNOnfaENtJRj9-V63iyfEXKeQ5BK9Vu6o4cW7wU4tiC0KpBZCrec68DJYue769DVWWJ9gU6fwLYknkGGA_6tVP66Q28aYt3c2Zf55xRe9SOusXbXicaLpWdZh4-052sUKSr0i62ntQ3jpsG9DT126jp58IVJs0lxTLLHFRlc_bSeU-biHfnpNkd1Os9PMIdfONzMqFzklqW7sG6EN-JESqj5JSYTKax48_UHq4eHr-p7_3TdSHef_wLf6DR-ceWtFATfzSGfCVDvraGtM3ZEOBNe06OPHz9pr6TJf0ptqm14bo1YSDd2NEHeMUTKhX_xxtKyIK2d2vus7WVpeuVzXdu0FQB3brduHP15caPei1T-eYw3IXDkP-03Vc_5h0C-p-Wv_CtOxGWvEDfW9_OkF9YwCFvbwLM0MXQTbq9Qy1pp7R-JoLvFYlY8S0zmcXhIgyXNzxMwh00uZnxcJrEr0sezmZhOA2ys3kYiiQsXoi-eV-Mzs5s21l5wALifyfzFtMAEiBX8_PR6iaMwsowipr-kE-YRcwzjfzwUshan7SxO7OAvhBng1Vw7GZ-NkhEGK2WL4wiH91BtO_vxrkzu56lzbgW6l3_ZtbJhnADpNsZ0TtE2GC21kAvIL4BCQ4sRSObzOk4T8LV-EzY9YWTnpNBnm6fp37wvvN4dsuvYuEVLPTAOs3HP33fmvQOmrDn1_y-FkyIzyKnUyp2gN3zN2hYRw0sxxehZNYaTs1HsvwFSeo9xzAVLd3M2OoXJK8Xi74k61wMJMPDIK1fBkWtifPFC8tTo9WWugIPV7wJZ51YEv78LYHlQGLZsMDR-0ewvb3CNRU2owe2GKfw8tdcjNv0sPSAFa_EHu3k5wGZsfWrVS8i1wPj6fEsLJ_z8ptT5tId4jgdersxVZFFb5PlNLrby5dh6Hoi18zQPGlFYuPyhhKWuJ71t8TNUETuN8bEVAzvedc9HTMxzKjcVhsWWK1C7e0n71kGtuuT61CdO46vXjCpIxC2dbIQ5xtrBOCVL5rnzNKaf2HqBy-qoc-wstbrzTNcfLJp_jepdxfcQ_wY_Rc)

The link carries the whole source in its fragment.
