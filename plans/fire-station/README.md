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
- **A lobby between bay and living side.** The bay's east wall is lined, front to back, with the
  watch room (its window on the apron), the gear room with sixteen turnout lockers, which opens to
  the bay and nowhere else, a turnout passage, and the decontamination room. The passage is a
  small lobby with a door to the bay and a door to the living corridor, so the two are never open
  to each other directly; decon opens off it and off the bay. Back from a call the crew can strip
  and shower in decon (two washers, a dryer, a laundry sink and a shower) before going on through
  the passage. It is a buffer, not a full separation of dirty and clean routes: the passage also
  joins bay and corridor directly.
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

[Edit this plan live](https://playground.archlang.uk/#z=pVptb-M2Ev7uXzFwPlzSKj5JtvJW7AHb7u4VaO-22C6uPSwWAS3REi8y6SPpOOlh__thhpRESbaTbPOhW8niMzOcFz4k5wTeCc3hV8usUPIGGNidOl-yR5BclNVSbXWlVAHGfQBK4idqJ8FYzbmdTU4mJ_BagtKiFJLVUHAjShmBVBYYaM7qZvAMPlYc2GZTCyZzDihFGCi0uOfnttJqW1Y3YCsOXJZCcgM1Z_d8cgIrpXdMFwb8V_TRSitpoVBKG1DSKnrJNhpVlAU9OR0jes7VGkXmdyAkjl3TF4UWdT05gUemC1jySsgiAqNQ-0rIEvg916Dxv4YbYLlWxjjpStkNs5WbADRsx40FIwoOakWf1MqifcIa4EXJo1Ytze1WS6iZ5KC30kCBEyrsDTDpbXeakppscgI5q2vAQQbUahXYNrA8CvBIBRQhmk_IWGcqqsKl5ZqsmZyQM9pZMWprK-cu7yQGFlXQSq1vyKIdq2uDnpUFZLMU1gSJv6zUVgdeJgdNTqBi9xwYLGZzWEPFWRGhWwOL1QrYUm0tzOmTBq4WZWWNm-a391w_OscwyDXfQaG4cUFJU0TWs1rJkuxYsse_GODMWNLXWbRjNq_IEmC2i6TJCdRK3RlQ6PJ2Rr-j_y05025IperCRQC6A9WtVX6H84gKqw2XBvx049ShLtwlg1WTE-cUcY8WYKjM4Ae1xgd0d0S_klnGarEhRFOpHdcYs-RBnitp2VpIl47OCvzM8g3Bd_nR6LdhxjAKPzBrnKRaLZePsBO2AkbuwXngLK-AY_S34eL1zJXWolB65uM8UB9O74TNK-4ybs2NibzCphO3ElZyY0jXyEVHofTanEEtuPeOyxgXhhGwXROMGABSCcOd6zbbZS1yl8pCNu4jeyLYVSKvoGKmscqb0ej_nZ9-mmCCQKVLBcvHZoSfZRc2lAQUN5GLMEz3IEcsW61gw_SdkOVssqmZhGlYTKfwvwnAVqIN6_UEoNSigCyeAGzYhmt4ncJGaauZsBMAk7OaQ3KTxPiFVNpWsN3QDxUvtjWnCTQTgJqXXBaTCcAJnP_JPx__bM0J2MLb3z8CwCuYkxr45pfXHz7im6R98_3rf9_-hm-SOI6h-zvBxQNnz0SQzTJYU1RFkHNpNa8xya0KngK4Nwh3OYQrON8AlxTS_WKBrtuxGue-TeWlshTCxuO-ef_-Ayq-SHuwcII4_QIVwQ7DORQF6SwjEzqBa6E1FjMH_-Pb128Ifj6GL1y5DPAUYgTlrRJl5XKwLXKwZDqYkh_hFWQj1bv4pAocIeg9d8UBQxgra6Phuw_v__kRNcyGKAXf2KpZp9xC2kUXiv_hJ9jr4F3FNfdK5HdtbmE2aNtN_Id_4PD0MhvIxVnA5Ef1RWGrLojdwog6RC4NNefwh5LcOErQZkGp1XZDFdhXvu3SKstq40oYYk2ARoLaGJi-33BN-WhcQoKLF1G80rdYoQFD5zSOID6D3p8Rf3Af6g8-Rmu25DVMX4cUZgpbpAYl06zksKrRCbmSueaWD8S5lQfFEWxfJImbZ3H80LrLi_utXbCm-JbEqdVK5K04pjfcClkO5NGqFcqjgDgbyrsYyPt7s9iROCfPWPW0fcRqQnkYR2cj-5KBvI9uoZr6D0lehemTC51va7fSOcFW1EOhtCQOhcK3gFLO9syqF_oGh03b2SehWytqYR_7sr400eQXn-kv9O84mNyySpokKIzc6-THjXwv_Gf8dOqlYjlsZBqr5NBA72rCvezhXg1x37tP_wq4qEghy-kT0dIa5xf16c_u3_9umUZyOLYSMx4ANqp-LJVsTfWRdZpcxHseXRycplm2_6l1VwMXvpxAGCw_-IozfWmceCJF09hTkqYyxRCZB1P5q6Mx016ALIkBHJJQPq7BlxMvAR10BqGEuJPwzvGi6ZEQPJTYyLQaSVfZ0BZcRl1Se0k_eZL2V6JofuYa5lZQoDQB0Bi3XnI9TLQEWvPGXhpVTloEHiAMzzdKryHx8pe8IOzjlhZpXyh8S8B7ZB8Vmr5M6HwkNIVv9gk-KnT-MqGLkdD5VwhdPCn0i1t0aS9FJMLt74yQZc2p0PNHpAbIUvhDzje2Ix037cZG4O58ZQEZjecRBcedfEHobnvoWVrNC2TQSHTUTkbEjbiewW9EJoSFNefWdAwAlpx2F8JG7V4TBeIHSvLZBKDixJgwnybgpRE1dwD8wXItlCY6u2HaCioORGVdRfOWEQfwhZDEtCNtJfI72rgghpfneBnTaisL-ESDPw84zGDne0OcGGfJb0eIbUX0NjyIwF15RPzIE86QzXhK-Cu8gk8ppd7lPI4_T4CopUCgeDZLvWnEAz0fwT0iajmzauPDC4E-ic9-uuhH8iQRMkeakUQSvz2Mt1TWOtr9QjycabfZKl4Vt7QZ2wOaxEkcH4C8jmMwO6xWQuKx0MAB7iBAbS0_fBLQTGynCHEzIoRLbnece5UohAPmNl80ahHj3aORVc33PXzkYo5vFmq7rPleMUTYyPrOeHxH3nOicGXpy3IB3ElCFuYk7RNBHI1Z2oVx3YDGT4ESyzo4PS0Hw-BsFKeXoeYjIfRF4D3PsNx-ZOQhx5MAXLgQ2yJ0nK_rTqz7IQiXnlyKl5HfEbWzyxG5gePTr3W8516HBHTs7pkS3ICeCM88D4kgysYs4G7s0CSNxOCgQWKFBz8j73h6Ferg5JIKHflKA1e5t0GIXA21cF_0E8mxrAOC8NfeXNKrYyLKx3UP33OrPXkaiKGPMPCuOjn4rhd3o0zFL0apOrDF5WfPb71U3e-oUaoeBG1TNawxLlWPhYNL1Z6YBI74oUjIDUERL5JQwMgNRdJHT4-ipyP09Dh62kefH0Wfj9Dnx9HnffTFUfTFCH1xHH0R5OFOyELtTJN_7hFW4oEXbWmkGhSEPCWDwaP_K8eW9g3q1dPLI-W0h5Ezw9dcWofhSlNblAMU_0uYHc_GybJjOGjcEziaqNvTYimB3ceofjpI7WAlezYInQ0-B6TvjJbwMEdxx8tC51PcEzwHJ3kZUN8qVyA6epZePFU8nkRMGjg_HemRb9MXfDt_wbeLPd8Gudaeu0XNHYNfrX32rbZaCrvFPUzxanWbK2lUjfsgcwesZEIa20tHtVoZjomRxf5MYBHHD5gmQgbcoYN14m7zigl_cuHYP_rS7wMvcK-PzmA57d9bLQ5ArkQtZHmbs6WQ3I7U9PPhNSU3HwDaaEHL0nEEWiAPICy5RG7VjnelxuWOHz5vpwp9g2ddDow-7YEVwmxq9rjHsKCCedTLOG4P0B4W8UFM8ip6Mxn6NKhQjaFxA5r0nNrStWNevbzK0KtJ61U8K8pCrzotDiG2iqZPK0oU_WsVvV48R9H0IOISb1grXq_GKg7iJu1pOc8Oa3kwovcCp1dHDMZzCMSyDJkfWpwii4toLTsLchZn4CDKrhKWLxVdsx9XJpu3VmIoDkG7UtTcoY4Kj96WPoQSOnC8aPWkhOnSz9Hcw8nXsGSv2UWj2HWYIgjSKdVeit-M7sKpAYHu42gH7s5nGuWDI4srf2TR6eUQQsVw_0vZ27pwQadjAr6BNpabOHRqcqafBdurNc-F_bJvHl1txuS47JKDIjftDe9mj5bNGzyG7W7c1yyvsPEl6ARof_NbqFEEdA0CLbmXeUXX35tzZ-Cq3prKR0Xs4izuRywzVW92eut9WOE6MV8BcJEdBCj045Pj0_lhBWq2lYV-vDVC3o1gxm4OUDqP-M6F41Pc7GS7OabYfHKKj2M81095YJvfPfeMo4OQQEY_VJnBpomjAF159ADd9AxbPW58d4WiS3g6VcM74aAZq20FoXYUqqm-w2ItiqLmEYEbtWKm6eXwPI3LYuyGlRZFyQMDuh13U0-bvL0MVza_7X4JEPKs5yDlajsgQSOoNGkpTOy52n4sY_Ei_wjSPAmL8mEgzWTJb6lt79lo2Z8xcRE_00QfQsMs3efHZ1laCFONSs8Y7TI7DCAH631M6_3FdbeOokld0RhBEPey92Dvb7HXZ6hIsKZm7aKKpKIjs-NIUCvmtJnTNeJFt6qnuKpfh4TL3h903GrFeWjbnBaoLOAIyWh6A87RdmpFDtVUvABWizu-bylf-KUc7yoesHfEX2IJf4k1WJCXiGXh9AGvtYhipZ1e6PXUFb9wjKRWQGo57IZmg7GLjAjLYCie-2q15O3AlGY2WSx6OyminVpZZlGJ7rLMrdhizaXBTpKbtt_GtE2d2DaINdBtJcNOUX_h095uhbcS-R3htz2H7hrI3aZhi07byUlXF3j0GkFeI_FqmkyZ5DN4i5dFtcCwww5IvPzQGCI8atqEulez8Fbp3e94p3Se4CwucEYWFP_YdxTBNb1JkiQb3TVlzV2TWMPpu98_CfTF5wgQ6ez8b_SqeWzi_zqOPX2i-6xAsu_c8NfK_Yve8Q3s-Ho0zS7GKl6EKn7v9HFtPHSRilp-3yke_tJt1FuNCYTEdDY63Xsm-kOd8OuByBAjZFaDs_aSrhhvgn5m3-_rl1bqD4xG3cRtuFAzMnYdN62ViF4rH4dBI3CzVFOzow8MtbXNaWZ5i1122PDB6PDfXVCfL7wRcdBkE8-b3p6mwcG3SE-HkM4o1_iNrZ4h5HXYMhFnWfxwdZXFXeeVVnKER42ZAxWT7Dru8LpKjmjj8RpN7OmTXIzGX11m_XabfwkjrNJNE-hIr5rt5C2m6E52d_sed5ENcOdjvcilB-aJ4qetePFDgjfCjWIfupAYKUVebyer7ePxuMklAZ_6jX7_6WpOT8jjx4_z1H3rgdzjJOy4aoNupBPtdAYO7GngqVjmK3TTC4TD9kaYa84detSpHSBeJxmxu67rJ2zqnU4GFWU-2q3mrDnBSdvFDil0BOfhVpw20fPRonR4dHK92Du6v_fEiuCbgFIXVGlrWhp3a-ieEWl6eXjEBMAKW3Nv7kar__DcDrqbXW3VGOLLR5i-1nn1M3NJ8GXyZfJ_)

The link carries the whole source in its fragment.
