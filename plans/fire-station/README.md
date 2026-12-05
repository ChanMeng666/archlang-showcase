# Fire Station

**A two-bay neighbourhood fire station on a town street. An original design: the engines drive
through the bay, out of the front doors and back down a lane into the drill yard, and the crew's
call route runs along one wall.**

![Fire Station](plan.png)

## The brief

> A fire station for two engines and a crew of four on shift, on a town street. Appliance bays the
> engines never have to reverse out of; a watch room that sees the apron; turnout gear one step
> from the engines; somewhere to wash contaminated kit as it comes back; a kitchen and mess, showers
> and four dorms for the crew; a lobby, an office and a training room for the public side.

It is not a real station, and it does not follow one.

## Design decisions

- **Drive-through bay.** One 11 x 17 m bay to wall centrelines takes two engines side by side,
  with two 4.2 m appliance doors in its north wall to the apron and the street and two more in its
  south wall to the drill yard. An engine leaves forwards onto the apron; back from a call it turns
  down the return lane on the west edge of the lot into the drill yard and drives in from the
  south, so none reverses across the footpath.
- **A tall bay.** The appliance doors have a 4.3 m head, for an engine of about 3.3 m and its
  lights, so the bay's walls stand 5.2 m while every other wall is a 3 m storey. The bay is left
  out of the derived walls and walled on its own, taller; where it meets the rooms beside it, its
  wall replaces theirs.
- **Clean and dirty kept apart.** The bay's east wall is lined, front to back, with the watch room
  (its window on the apron), the gear room with sixteen turnout lockers, which opens to the bay
  and nowhere else, a turnout passage, and the decontamination room. Back from a call the crew
  strip in decon (two washers, a dryer, a laundry sink and a shower) and step through the passage
  into the living corridor; on a call they go the other way, through the passage into the bay.
- **Three zones.** The plan groups its rooms as Operations, Public and Living quarters, and the
  room schedule subtotals each. The public come in at the lobby, which has a door to the
  corridor. The crew come and go by a door in the bay's south wall, on a path along the building
  from the staff parking. The living side (kitchen and mess, showers, a small fitness room, four
  dorms) lies east of the bay, away from its noise.
- **The office doubles as the training room.** 8 x 4.5 m, with two desks, a meeting table and a
  whiteboard, off the lobby on the public side.

The engines are not drawn. The furniture catalogue has a car, and a car stretched to the size of a
fire engine reads as a limousine, so the bay is left clear.

## What the source shows

The four appliance doors are one loop, two in each end wall of the bay, at the same stations, so
each engine drives straight through:

```arch
let BAYS = [2500, 7300]
for i in 0..2 {
  door garage on r_bay.top    at BAYS[i] from r_bay.left width DOOR head HEAD
  door garage on r_bay.bottom at BAYS[i] from r_bay.left width DOOR head HEAD
}
```

The bay's taller walls are the derived walls with the bay left out, and one wall round it:

```arch
walls from rooms exterior EXT partition PART {
  except r_bay
}
wall exterior thickness EXT height BAY_H around [r_bay]
```

The zones are blocks round the rooms they hold, and `describe` totals each:

```arch
zone public "Public" {
  room id=r_lobby  at (14500, 0) size 3000x4500 label "Lobby"  uses entry floor stone
  room id=r_office at (17500, 0) size 8000x4500 label "Office / training" uses office floor carpeting
}
```

The lockers are one loop down both long walls of the gear room:

```arch
for i in 0..8 {
  furniture locker against r_gear.left  offset 2400 + i * 500 size 500x500 in r_gear
  furniture locker against r_gear.right offset 2400 + i * 500 size 500x500 in r_gear
}
```

## By the numbers

Under `@chanmeng666/archlang` 1.71.0 (`describe --json`, [describe.json](describe.json)): 15
rooms, 433.52 m² to wall centrelines and 406.85 m² net; 22 doors and 14 windows. The zones:
Operations 246.5 m² (the bay alone is 187 m²), Public 49.5 m², Living quarters 137.52 m². Its
`heights`: a storey of 3000, the bay's wall 5200, and a head of 4300 on each of the four 4200 mm
appliance doors. 772.76 m² of footpath, apron, return lane, lawn, parking, crew path and drill
yard. The main entrance is `d_entry`, the lobby door. 16 lockers, 4 beds, 3 showers. An A2
portrait sheet at 1:100, with the room schedule and a legend.

`validate --strict` and `lint` are both clean ([lint.txt](lint.txt), [lint.json](lint.json)). The
lint coverage line says what it did not check:

```
  lint coverage: skipped orientation (the plan declares no site).
```

The plan has no `site` block, so no room is checked for the side the sun comes from.

The 3D preview beside the plan comes from the same file, with the bay standing above the rest.

## Reproduce it

```bash
npm install
npm run render fire-station      # plan.svg + plan.png
npm run overlay fire-station     # plan-annotated.svg + .png
npx -y @chanmeng666/archlang validate plans/fire-station/plan.arch --strict --json
npx -y @chanmeng666/archlang lint     plans/fire-station/plan.arch --json > plans/fire-station/lint.json
npx -y @chanmeng666/archlang describe plans/fire-station/plan.arch --json > plans/fire-station/describe.json
```

## Open it in the playground

[Edit this plan live](https://playground.archlang.uk/#z=pVptj9s2Ev7uXzHwfrik1fok2dq3IgekTXIF2rsUSXDtISgWtERLvJVJH0mv1z3kvx9mSEmUZHt30_3QVLL4zAznhQ_JOYN3QnP4aJkVSt4AA7tT50u2B8lFWS3VVldKFWDcB6AkfqJ2EozVnNvZ5GxyBq8lKC1KIVkNBTeilBFIZYGB5qxuBs_gU8WBbTa1YDLngFKEgUKLe35uK622ZXUDtuLAZSkkN1Bzds8nZ7BSesd0YcB_RR-ttJIWCqW0ASWtopdso1FFWdCT0zGi51ytUWR-B0Li2DV9UWhR15Mz2DNdwJJXQhYRGIXaV0KWwO-5Bo3_NdwAy7UyxklXym6YrdwEoGE7biwYUXBQK_qkVhbtE9YAL0oetWppbrdaQs0kB72VBgqcUGFvgElvu9OU1GSTM8hZXQMOMqBWq8C2geVRgEcqoAjRfELGOlNRFS4t12TN5Iyc0c6KUVtbOXd5JzGwqIJWan1DFu1YXRv0rCwgm6WwJkj8ZaW2OvAyOWhyBhW758BgMZvDGirOigjdGlisVsCWamthTp80cLUoK2vcNL-953rvHMMg13wHheLGBSVNEVnPaiVLsmPJ9n8xwJmxpK-zaMdsXpElwGwXSZMzqJW6M6DQ5e2Mfkf_W3Km3ZBK1YWLAHQHqlur_A7nERVWGy4N-OnGqUNdOEbU5AwKoe0e7oQF6cOK5RV3YLW4R6swfGbwg1rjA4ZARL-SqcZqscHgJVfyXEnL1kJSak3OSLsIdpXIK6iYCzvK00rtuHbBZyzf9HKosWHDjGFlECpen1xpLQqlZz7GAzXhxZ2wecVdtq25MZGXZSJgYNboj5WwkhvjlaPIKJRem5dQC-4947LFhWAEbNcEIhoglTDcuW2zXdYid2ksZOO6Wi2X-9BsRgHXuKDR_7vJWTeRBIFKlwqW-2aEn1gXMpQAFDORiy5M9SA_LFutYMP0nZDlbLKpmYRpWEin8L8JwFaiDev1BKDUooAsngBs2IZreJ3CRmmrmbATAJOzmkNyk8T4hVTaVrDd0A8VL7Y1pwk0E4Cal1wWkwnAGZz_yT8f-2zNCdjC298-AcArmJMa-OaX1x8-4ZukffP963_f_opvkjiOofs7w4UDZ89EkM0yWANGdwQ5l1bzGhPcquApgHuDcJdDuILzDXBJodovFOi6Hatx7ts0XipbAZeF8bhv3r__gIov0h4snCFOvzhFsMNwDkVBOsvIhE7gWmiNhczB__j29RuCn4_hC1cqAzyFGEFpq0RZwU7YqitwsGQ6mJIf4RVkI9W7-KTqGyHoPXf1AEMYq2qj4bsP7__5CTXMhigF39iqWaPcItpFF4r_4Sc46OBdxTX3SuR3bW5hNmjbTfyHf-Dw9DIbyMVZwORH9UVhqy6I3aKIOkQuDTXn8IeS3Dg60GZBqdV2QwXTrQ9mu7TKstpQsBHWBGgkqI2B6fsN15SPxiUkuHgRxSt9i9UZMHRexBHEL6H3Z8Qf3If6g4_Rmi15DdPXIX2ZwhZpQck0Fs9VjU7Ilcw1t3wgzq06KI5g-yJJ3DyL44fWXV7cr-1iNcW3JE6tViJvxTG94VbIciCPVqxQHgXEy6G8i4G8vzcLHYlz8oxVj9tHjCaUh3H0cmRfMpD3yS1AU_8hyaswfXKh823tSKcTbEU9FEqr4FAofAso5eWBWfVC3-CwaTv7JHRrRS3svi_rSxNNfvGZ_kL_joOJliFnfoLCyL1OftzI98J_xk-nXiqWw0amsUoODfSuJtzLHu7VEPe9-_SvgIuKFLKcPhItrXF-UZ_-7P7975ZpJIZjKzHjAWCj6n2pZGuqj6wXyUV84NHFwYs0yw4_te5q4MKXEwiD5QdfcabPjRPHS9w09pSkqUwxRObBVH50NGbaC5AlMYBjEsr9Gnw58RLQQS8hlBB3Et45XjQ9EYLHEhuZViPpKhvagsuoS2ov6SdP0v5KFM3PXMPcCgqUJgAa49ZLroeJlkBr3thLo8pJi8ADhOH5Ruk1JF7-kheEfdrSIu0LhW8J-IDsk0LT5wmdj4Sm8M0hwSeFzp8ndDESOv8KoYtHhX5xiy7to4hEuL2dEbKsORV6vkdqgCyFP-R8YzvScdNuagTuzFcWkNF4HlFw3MUXhO62hp6l1bxABu13IxFxI65n8CuRCWFhzbk1HQOAJafdhbBRu89EgfiBknw2Aag4MSbMpwl4aUTNHQB_sFwLpYnObpi2gooDUVlX0bxlxAF8ISQx7UhbifyONi6I4eU5Xsa02soCPtPg3wccZrDrvSFOjLPktyPEtiJ6Gx5C4I48In7kCWfIZjwl_Aiv4HNKqXc5j-PfJ0DUUiBQPJul3jTigZ6PKOlMnFm18eGFQJ_F73666EfyJBEyR5qRRBK_PY63VNY62v1MPJxpt9kqXhW3tBk7AJrESRwfgbyOYzA7rFZC4pHQwAHuEEBtLT9-CtBMbKcIcTMihEtud5x7lSiEA-Y2XzRqEeM9oJFVzfc9fORijm8Warus-UExRNjI-s54fEfec6JwZenLcgHcSUIW5iQdEkEcjVnahXHdgMaPgRLLOjo9LQfD4GwUp5eh5iMh9EXgPc-w3H5k5CHHkwBcuBDbInScr-tOrPshCJeeXIqXkd8RtbPLEbmB49OvdbznXscEdOzuiRLcgJ4IzzyPiSDKxizgbuzYJI3E4KBBYoUHPyPveHoV6uDkkgod-UoDV7m3QYhcDbVwX_QTybGsI4Lw195c0qtTIsr9uofvudWBPA3E0EcYeFedHHzXi7tRpuIXo1Qd2OLys-e3XqoedtQoVY-Ctqka1hiXqqfCwaVqT0wCJ_xQJOSGoIgXSShg5IYi6aOnJ9HTEXp6Gj3to89Pos9H6PPT6PM--uIk-mKEvjiNvgjycCdkoXamyT_3CCvxwIu2NFINCkKeksHgsf-VY0uHBvXq6eWJctrDyJnhay6tw3ClqS3KAYr_JcyOJ-Nk2SkcNO4RHE3U7XGxlMDuY1Q_HaR2sJI9GYTOBp8C0ndGS3iYo7jjZaHzKe4JnoKTPA-ob5UrEB09Sy8eKx6PIiYNnJ-O9MS36TO-nT_j28WBb4Nca8_douaOwa_WPvtWWy2F3eIepni1us2VNKrGfZC5A1YyIY3tpaNarQzHxMhifyawiOMHTBMhA-7QwTpxt3nFhD-5cOwffen3gRe410dnsJz2760WRyBXohayvM3ZUkhuR2r6-fCakpuPAG20oGXpNAItkEcQllwit2rHu1LjcscPn7dThb7Bsy4HRp_2wAphNjXbHzAsqGAe9TKO2wO0h0V8FJO8it5Mhj4NKlRjaNyAJj2ntnTtlFcvrzL0atJ6Fc-KstCrTotjiK2i6eOKEkX_WkWvF09RND2KuMTb1YrXq7GKg7hJe1rOs-NaHo3og8Dp1QmD8RwCsSxD5ocWp8jiIlrLXgY5izNwFGVXCcuXiq7YTyuTzVsrMRSHoF0pau5QR4VHb0sfQgkdOF60elLCdOnnaO7x5GtYstfsolHsOkwRBOmUai_Eb0b34NR8QPdxtAN35zON8sGRxZU_suj0cgihYrj_pextXbig0zEB30Aby00cOjU500-C7dWap8J-OTSPrjZjclx2yUGRm_aGd7NHy-YNtQK0N-5rllfY9BLc-Le_-S3UKAL8eyE7ci_ziq6_N-fOwFW9NZWPitjFWdyPWGaq3uz01vuwwnVivgLgIjsKUOj9o-PT-XEFaraVhd7fGiHvRjBjNwconUd858LpKW52st0cU2w-OsWnMZ7qpzywze-ee8bRQUggox-qzGDTxEmArjx6gG56hq0eN767QtElPJ2q4Z1w0IjVtoJQmwnVVN9hsRZFUfOIwI1aMdP0cniexmUxdsNKi6LkgQHdjrupp03eXoYrm992PwcIedZTkHK1HZCgEVSatBQm9lztMJaxeJF_AmmehEX5OJBmsuS31LL3ZLTsz5i4iJ9oog-hYZYe8uOTLC2EqUalZ4x2mR0HkIP1Pqb1_uK6W0fRpK5ojCCIe9l7sPe32OszVCRYU7N2UUVS0ZHZcSSoFXPazOka8aJb1VNc1a9DwmXvjzputeI8tG1OC1QWcIRkNL0B52g7tSKHaipeAKvFHT-0lC_8Uo53FQ_YO-IvsYS_xBosyEvEsvDiAa-1iGKlnV7o9dQVv3CMpDZAajfshmaDsYuMCMtgKJ77arXk7cCUZjZZLHo7KaKdWllmUYnussyt2GLNpcFOkpu238a0DZ3YMog10G0lwy5Rf-HT3m6FtxL5HeG3_YbuGsjdpmGLTtvFSVcXePQaQV4j8WoaTJnkM3iLl0W1wLDD7ke8_NAYIjxq2oS6V7PwVundb3indJ7gLC5wRhYU_9h3FME1vUmSJBvdNWXNXZNYw4t3v30W6IvfI0Ckl-d_o1fNYxP_13Hs6RPdZwWSfeeGv1buX_SOb2DH16NpdjFW8SJU8Xunj2vjoYtU1PL7TvHwl26j3mpMICSms9Hp3jPRH-qEXw9EhhghsxqctZd0xXgT9DL7Xl-_tFJ_YDTqJG7DhRqRseO4aa1E9Fr5OAyagJulmpodfWCorW1OM8tb7LLDhg9Gh__ugvp84Y2IgyabeN709jQNDr49ejqEdEa5pm9s9Qwhr8OWiTjJ4oerqyzuOq-0kiM8aswcqJi47hKP11VyRBuP12hiTx8kq4Px16hNeOH-L2GEVbppAh3pVbOdvMUU3cnubt_jLrIB7nysF7n0yDxR_LQVL35I8Ea4UexDFxIjpcjr7WS1fTweN7kk4Bd-o99_uprTkzdh8DhP3bceyD1Owo6rNuhGOtFOZ-DAngaeimW-Qje9QDjsYIS55tyDHg0RaeYvg56cj2FT73QyqCjz0W41Z80JTtoudkihIzgPt-K0iZ6PFqXjo5PrxcHR_b0nVgTfBJS6oEpb09K4W0MPjEjTy-MjJgBW2Jp7czda_YfndtDd7GqrxhBf7mH6WufVz8wlwZfJl8n_AQ)

The link carries the whole source in its fragment.
