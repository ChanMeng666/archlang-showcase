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

- **Service rooms uphill.** The uphill (north) strip, 4.2 m deep on both storeys, holds the entrance
  and every service room: drying room, boot room, stair, WCs and kitchen below; linen, washroom,
  WCs and store above. Everything people sit or sleep in faces south.
- **Boots stay at the door.** Walkers come in through the boot room, with a bench, a shoe cabinet
  and a coat rack, and hang wet gear in the drying room beside it, warmed by two radiators, and
  then step into the stair hall. (`lint` names the boot-room door the main entrance, on the
  basis of the street side the `site` block declares.)
- **One dining room for everyone.** 71.34 m², five long tables of ten, a fireplace on the west
  wall and two sliding doors onto the deck. The warden's room, with its own shower room, opens off
  it beside the kitchen, which has a service door to the supply yard.
- **Four bunk rooms of eight.** Each is 3.75 x 4.6 m to wall centrelines with four bunk beds and a
  south window, off one landing that runs the width of the house.
- **Two ways down.** Thirty-two people sleep upstairs, so the landing has a second way out: a door
  at its west end onto an outside escape stair, which comes down beside the dining room's west
  wall to the deck. The plan writes it like the main stair, with one id on both storeys.
- **The stair.** Two flights of eight goings of 250 mm and a half landing give 18 risers of about
  167 mm for the 3.0 m ground storey. The escape stair has 16 goings of 250 mm, 17 risers of about
  176 mm. The language draws the flights; the riser counts are the design's arithmetic, not
  something `describe` reports.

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
  flight  at (SX, 1150)        size 1000x2000
  landing at (SX, 150)         size 2000x1000
  flight  at (SX + 1000, 1150) size 1000x2000
}
```

```arch
void id=v_stair polygon (SX, 150) (SX + 2000, 150) (SX + 2000, 3150) (SX + 1000, 3150) (SX, 3150) rail 1 3
```

The escape stair is a straight flight, written on both storeys with the same id; the ground floor
paves its foot, the upper floor decks the landing outside the door:

```arch
stair id=esc at (-1350, 5400) size 1200x4000 dir up width 1200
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
doors and 10 windows, 138.54 m² net, at a storey height of 3000; the upper floor has 10 rooms, 10
doors and 9 windows, 136.91 m² net, at 2800. 52.51 m² of porch, supply yard, deck and the escape
stair's foot on the ground floor. Two stairs join levels 1 and 2: `st` and `esc`. The main
entrance is `d_entry`, the boot-room door. 16 bunk beds and 5 dining tables. An A3 landscape sheet
at 1:100 per storey, each with its room schedule and a legend.

`validate --strict` and `lint` are both clean ([lint.txt](lint.txt), [lint.json](lint.json)), and
lint reports no family it skipped.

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

[Edit this plan live](https://playground.archlang.uk/#z=1Vrfj9s2En73XzHwPjR78S4keWV7t9gD0jZtgcs1QZIiKYpiQUu0xVtZFEhqve4h__thhpREybK92-bl8uCsZc435Pz4OBzqDP4tq8IwUcDPlbkBBmYrL7SRiu9A8VW15rCSCkwmlNldmK2ELcvvudIgC2AFsLwUBYdE5pejs9EZvCpAKrEWBcsh5VqsiwkU0gADxVkOWWUu4WPGQeey5KCE5hqMBJNxKKQy2Q39yQujWJFwYEVKDzRXDyLhozNQUm40aGFwAvhTVWYiz0GLlE-a8akoRLGmwfSMP3C1g2VV3NtnK5Zw0LIyGcgHrqwMT-5HZw3EA8tzvrOrwhmvlayKFFa5lAqEhjJnRcFTsI9lwUFVOQe5gk1t0qwy-gaWUhoN2rAdMGM1Saku4ZM15OgMErnhIHA5SlbrjMagFM11Ahkr1rDlBtacKTuOQ6p2zQqXHFcPwjQGKEAbXo7OQBTOutowoSBjeT4ZtFA7pirRI0ueWk9tmUp58Y22Q2XJCw1ytUKB0ZkPM4GCP5ram_fCJBkvrP1-lJVqra-hKkmVBp1zXnrRNQEu1hmBMKewgFUjveSpngDLc3Qg6iUXXmLcwZbpzE4Do_TT9zgQclHwol0kAwptMOye94MHPUdGYBsOOStSUazJAqOz-itkTIPNgZ2GVG6LG89uzjG-oUmnAWE0bLk2wGkO6H5aYTE6A1kZ0s51wspa2mTMUFRYLbWD-35zpsbAvRxhPMLYT-cx_HcEUBWofrMZAayVSCEORgAlK7mCV1NaGWkeAeiE5RzCmzDAIZSOUJX0Q8ZTDG7y3ggg52tepCP8SRhOagC0UZwbK0cPMr4Rusy44s3DLyhzBhd_8x8te6XYhhPcd9Jk1rM7DTpjilM-hvFlAI8QBpcBbGApH9FgW4yeBAmGY3DoG5gGAWw26Aiu6Gc9gZCeEXjJlBFGyELbfKhDxihRwotf3r7_-DOknJfnkMk81fv85bjLGu9b-l1xbQgceUjXUYx2NfDm9S8AcAthHJAf8NkPr9_ZZ0H7zGq-hauoefT680caNm2evHv1_qMTtJb_WEfoDQXyKsd0w4R2ibeWoljT9ygms9i0yVi-qrNgAuGCmFvROLaUlV1MOJujhN0vOEzJ7I42rXcc92OGlYLj0tFXqWLbAhN96flxApqie4dDCB5dqjO2MrWlPnyGW4jj2FsaxcQ3GlKx4YVGp03apO5puIGtEsZwVJ3wCSRI-MjkwFmSwVaYDDK5hRVTVn9l2n0KkgyzTBvMH3iR5EjNjkFKqZKs3p78bePcrp9ENaiqcIMI3qeimpCRNCYNRVBkeTTxbZP9RGg29GwswWtcQi60QTW6nj9XFHETL6gn3vPasJ8_wC38fhHGwQSiIAgmEMf4eR3iZxhc039xGAd_OInfPAkKTBzmfk_kppQFL4z1zl0qNvpFce5YA6NFIHcGl5exewboP3jx-cPvAl5C-McEEPn84p_0qP6Ku5BGwiGZL6NGDjPoJdBcarmL9lsjBi9hQYnSnUTUnYSV_A31tkC_1TNr0MJrB-XN42JgCpjJNLdGMpqTpGPG27_3D356__bXX36AH9-8ffuefPPAcwhh_JMXhmPIbLJPgyBwq6X9RKS36i5VO1o9M_AimEBwDs0_Lf7kFBCPSDoAOVvyHMY_tKXIGCqs6CojcmF2rlgyIuc9JVTdOCU2who9pGQa95V8V9dDYwCrBEm2VqGNLPo6cAuuddj47emY9XV8aLbusdNBGIlQSZUzTJdmRZslVz192yRsDGczpasvXATBYxR6-j59P26NS_q2yWGbbZOoh49g518N31VshO9yvF4A4V-FfXv9y0qMW_wa46ASV77U0UVc4SsJo2kQPMaLIGiiqy14XHQ5jGOuWDKTOVMRYqvJxvAcTdVxfSa3XI09UxHEYWdQVdzRMLuy3mg1YIS1ziCJjgae2sOIvxDSQ1UIrJTcuIKZPxquhFS0xTfkTdv7yBVfVIKmt9pAaov4rUhNRiVDw2h2u7ez_vB5AiERUSdIMbujwJEZNJVvI-EJeHwQthJdHUh2lN9W1YCOL3YBtiik2ljfIBW7s5J3DvKPR22V3VTBXmGMUJaH6bCW3qZ3li1kAZZ8Lo0sUQVWglj2tbbSW4QRBXq4h2GpccnNlvMaiPZqy5rMQHQdBNZv2jBlHO7CgzXSju5BW0IchKZFMkN8tY993cdGyR64ZaYW3CISOP7EDIRB_JR5b5NwDzo6DB09CzrqQVv-TmW1zPmwBudytPvVkG3CfcOTRE_RvTCdNdSwpMNjxU6s7NndDezbh6n0ILYjEWagCZv6IcXnIVPRiL4inXUWUWNbRURmzMDM04PPLnO-OuwSHNFTg4cZsGlUn_AV5TsG6KATrodyylbrfjHbLXPptIwseAPhbP9QQodi0oSDHUd9Yw_ZDh-nPIFw3j-pQDifwQbZBFsMJXvgKaww2fwzNh2oO7TKdUKMdhFOsYyLievdjoXbIjJHl3cjx2-yMrX51ndcJ6SsZA81qzrE6x5iI-_RD0_uQ1jn7E-e3ulcEDHLNqoul9IY7HTYonLfFZglA5jR0zAXhzF9Bt-KIpVbfQN647Ez9fsmKMPrR7bB1nK1FYSEab7B04Kdhdp5qYDhq_GU1FhnUMgn-MXQpOdd6ZV45Cn5qrAk56mMG5XxMZV1Mjit6NMBPgoasPApYE1mhdODmTWE1l3PniPjQUeGi2eBhKh0AOWoYxy32XU1izg53mkd1mBETkcJJ0Gs5iuYdRzYqTW8FiryZFNqtDG5qlQhTKU4KJYKZqQCtsbTu3GxSfxZnwGtqiaDgwDrmHa3Pwlmp-3Qrhuw4DjYkhdJ5iFR9HfmFTdQM8tVFqqpFFosnUl-l7ClKLjpQzov7IFSAYjxfgg0kczcKZbc9xE763XJ8SfHlHuMO5P0vfbpez3kn23ioWMKd8GnNV5dwnj2YxrLzY4wpnEtGh0W7SmNukoXrWB0UmfUt2_kS_sGcOxgW8-KFWte95psZ2rb9Pi1KO6hKlJ3wcEZbqo2awYsuFIiXXNvUj6nuVld1T7C4828nqFf-vhur6heOgpIRNnmzOw4pDby4cQMo2aK16fxyHp3mZTpc0Djr7DuaYOIPHpqniWj08s-op_mUZd-TkC6p3cUI_vA-9nTctEJ5FToDC9jBk3QwY3CPlKHntsD3Q2sxAOHXBZrMGyZcz2xTVrNmcFB2MVtQ3qwpehPEIHvCMh2U4IAXoKAfwD2BCYQT4PuWbWhTO_88KWfPkLxMsd7RY_U7a7ZIeNwAMsjBinvdcbz1T5KNw19Rm_I10F2yjF7DhjI9yVPHcHUR4UkkwosDV1YR63ySmdt5DeH9hZFpLeru23K9T3Qh8dpdvN-Soh6J5oWWa5WIuF32C1Xts8yDbBSXsybTkK9U7jbwHoihzE1tXncAHsoOr3q671Fd3nfKzncOtuFNUeoI9zfHsSc-Lwr7ruzvVK4cfcM3QLb3gYMF9he-x3b1eej_fOJhfROJ9Hc9rBnjc1tvyduG3TvUGa8j7XDo68HRRcGE-LSGgqDl2Ki7sJVZZnvACUHAGlt9GHPTXHgbhnqXMW8faSjT9075Mn9uG9-4Vqcs2uazqyZzsyG5PHx0-mp8bLKcce1S6a-84W35vBqMKI6UrYjfhF6NISbxOK41Cy2tzOerqnfmvNpcTpAi6VICpF4tEgliOXFq5nFXrTYCxcGDRl-pRuMX9-9e_2-d4ERwfjXEm-su_cX0WLg_sJe-XdvL3oXFy463uDIcdOOxWtBhu-7HOkrM-yydC8tevcVTbfXvo0wfkozGRsYAKXMd2tZeJcV7TWC-ws1nGNYBfvfbEviRecvN8IC0pemrWstYDsn4-dfdlTUU-xfdfTuIbxriJO3DxV1Evt3G38D0L7p0b_M6N1kNBc_UvHxk8NgSRc9LsRi1_avI2EeB49XHqd917x0FI6P9P17GqJaw3Te9ptOaoieoWFaa5jHwdM1TJ-h4arWEIZRr2l2RMPVMQ1f6XaE-of_N_cj-PkgRYoLeLiza2nIolFqwSwv7T2Yek_C7pP6T8UE3hRPR7UbV_RqHL18Vu9yz26H-oY-1BDFFrC3qxOgJa6j3VAnSV0f9IKtoPpt-sVQ99krhNo6iJDb_jlxsu2eNzvKQWRql9OwE1C0gWD3bB57DX_d6cPv3SzggBO41fPucarORc4hxN71jX127GKi6lziDMI2rDzYl91bOg0_AbkMT_tmeWq5y-gJIKcWt5w-AWR6CuTqCSBXo2NNU515Xrp-WgObotcPw4O99m5juPpL7XLyq9ffDo73t493-8PjDeLe6OhZo6fPGn31rNFhL-s7B73uS6_ubdhJ55U1GzC85MzwFJjtjtSvgNkXyQZ7IlfNfoevbj3CLZX4uCXvnQlwAnfYKEBufrTbyYTeuatrhevufnhKdD77S6KzuFH7l0Tns2HRL71eSf0KMb0-bLlqoHPS6SIQo9smgpHlUzsIhyCOi584we11FpqdxbtTsAe667b14jaXfj-r0-OojnTUq9Mt9epgT31AuK_4UFe9Ot1Wr4711QfkDcvzgesPy43d5XfvVJqWcFsEnES1HOh3mZuu3rTTZm03wSdidmY67fYK91ApBYwwef0ed6nkf3hieu-S210L39S9W-5g_Eol2RtWrMeE8GX0Pw)

The link carries the whole source in its fragment.
