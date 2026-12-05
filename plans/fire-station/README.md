# Fire Station

**A two-bay neighbourhood fire station on a town street. An original design: the engines drive
through the bay, out of the front doors and back in from the drill yard, and the crew's whole call
route runs along one wall.**

![Fire Station](plan.png)

## The brief

> A fire station for two engines and a crew of four on shift, on a town street. Appliance bays the
> engines never have to reverse out of; a watch room that sees the apron; turnout gear one step
> from the engines; somewhere to wash contaminated kit as it comes back; a kitchen and mess, showers
> and four dorms for the crew; a lobby, an office and a training room for the public side.

It is not a real station, and it does not follow one.

## Design decisions

- **Drive-through bay.** One 11 x 17 m bay to wall centrelines takes two engines side by side,
  with two 4.2 m appliance doors to the apron and the street and two more to the drill yard
  behind. The engines leave forwards and come back in from the yard, so none reverses across the
  footpath.
- **The call route along one wall.** The bay's east wall is lined, front to back, with the watch
  room (its window on the apron), the gear room with sixteen turnout lockers behind a double door,
  the decontamination room (two washers, a dryer, a laundry sink) and the workshop. Each opens
  straight off the bay.
- **Three zones.** The plan groups its rooms as Operations, Public and Living quarters, and the
  room schedule subtotals each. The public come in at the lobby; the crew come and go through the
  bay's side door. The living side (kitchen and mess, showers, a fitness room, four dorms) is one
  corridor east of the bay, away from its noise.
- **The office doubles as the training room.** 8 x 4.5 m, with two desks, a meeting table and a
  whiteboard, off the lobby on the public side.

The engines are not drawn. The furniture catalogue has a car, and a car stretched to the size of a
fire engine reads as a limousine, so the bay is left clear.

## What the source shows

The four appliance doors are one loop, two on each long wall of the bay, at the same stations:

```arch
for i in 0..2 {
  door garage on r_bay.top    at 2750 + i * 5500 from start width DOOR
  door garage on r_bay.bottom at 2750 + i * 5500 from start width DOOR
}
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
rooms, 433.52 m² to wall centrelines and 410.16 m² net; 21 doors and 14 windows. The zones:
Operations 246.5 m² (the bay alone is 187 m²), Public 49.5 m², Living quarters 137.52 m². 480.93
m² of footpath, apron, lawns, parking and drill yard. The main entrance is `d_entry`, the lobby
door. 16 lockers, 4 beds. An A2 portrait sheet at 1:100, with the room schedule and a legend.

`validate --strict` and `lint` are both clean ([lint.txt](lint.txt), [lint.json](lint.json)). The
lint coverage line says what it did not check:

```
  lint coverage: skipped orientation (the plan declares no site).
```

The plan has no `site` block, so no room is checked for the side the sun comes from.

The 3D preview beside the plan comes from the same file.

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

[Edit this plan live](https://playground.archlang.uk/#z=pVrdc9s2En_XX7EjPzRpZJekRNnKTW4mbZJ7aO_SSTPX3nQ6HoiERJwpQAUgy-pN_vebXYAk-CXbrR9siwJ--73Y5eICPgjN4SfLrFDyNTCwR3W5ZieQXGyLtTroQqkcjFsASuISdZRgrObcXk0uJhfwVoLSYiskKyHnRmzlDKSywEBzVlabr-BzwYHt96VgMuOAVISBXIt7fmkLrQ7b4jXYggOXWyG5gZKzez65gI3SR6ZzA34VLdpoJS3kSmkDSlpFD9leI4syp0-Oxxl9ztQOSWZ3ICTu3dGKXIuynFzAiekc1rwQMp-BUch9IeQW-D3XoPG34QZYppUxjrpSds9s4RTw_p7rk9vBINP8CLnixmkrY2UJ-iDxI4cjOwErldwSypqdvjLAmbFwZGXpNHRkNitAK7UDZnEZaoCENZybATFLtV6f_kb_bjnTbuuaG5FzEBYKVeZumz1oqQ4WSpXdcW1mxJGxfO8o7CqeHFbOMyUt2wnpbO848jSPSt-ZQu09i06zlt1xyIW2J7gTFtXPxLawIGSHADDTMrTmyJoTvxT3qEfi_sWdsFnBnag7bswMTKGOxDsDs0PVboSV3JjJBTE4g406aMiV3pmX6F4oYqa0FrnSsDloW3BNGp8BQ2PUbEklDAe1qXh03OwP61Jk5D2TC3QdL2-gc7I3uRdyuVUtL3UWJmHQVa8m-5JJmIZRN4X_TQAOUlgDu90EYKtFDmk0AdizPdfwNoG90qhMOwEwGSs5xK_jCFdIpW0Bhz19UfD8UHLSg5kAlHzLZT6ZAFzA5V_88SHHdpyALbz_5TMAvIE5sYFPfnz76TM-iesn3779z-3P-CSOogianwvMMqgaM4P0KoUdcJYVM8i4tJqXQnKwKvgUwL1DuOsuXM75HrgkrW-UBia9a5FJjqy8Q5eqQmqtbAFc5sbjvvv48RMyvkhasHCBOE2-QvvN4IimDElBcpWSCA3BndBa6Qr-w6eP__qM8GkXPud7W1Qu50K8sR3K-933MKi-Y8E1b-Ku9m9jmbaNWJ_-iduT67RDF2MCI-Qrg-LYonERwiQeZujsttCcwx9KcuMyc-1jW60OewpilxPMYW2VZaUhUxLWBGgnqL2B6cc91-Ttxrk7OGuI_I2-xYQAaJgX0Qyil9D6MeIP7h3pwXtAyda8hOnb8CSZwgEz9JZptuWwKZXSkCmZaW55h5zLr0iOYNskidw8jaKH2lye3M91Wp7iUyKnNhuR1eSY3nMr5LZDj3JySI8c4mWX3rJD7x9VKidyjp6x6nH5KG-H9NCPXvbkm0dteu9w27RWBNE7WFEKe_L0rCi7tOgI6NKCV5gVopcDxCpd-tNjOkorkO1L5Ug-F09_pL99P6Kc7LiJ0XpkWcdDVBnUM_ADLp16yphnKrrGKtkV0luZcK9buDdd3I9u6TeA2VoKuZ0-4ii1cP7Ym_7g_v5-YNpyPRAtGOwAsFflaatkLap3qhfxMhr46FzgRZKmw5_gFcQpmqyCCx9OIPST73yy8ZIVeAZnQmeH0pUJ53zlyLVTY4tJUmVCbhKo8id30E9bDrlmthinsD3twGcST-GG_DCkEDUUPrjKYXrG5cdiGmuRitJN2pUFzycXz57S976M-YaKGK-5qrbJyVEqB6iE26257gZ2DLV4fSv1kibl_wcI3fOd0juIPf01zwn7vKR50iYKrwh4gPZZosnziM57RBP4eojwWaLz5xFd9IjO_wTRxaNEv-B5i_W-cdUnnbfAHyzXQmmqrPZMW0HhRFWVywFqzyWsuT1yLqFKd3j4-qRAZznECdVfXzqHeruOweP8qACbAd85Ufkxo6dhg0SNkT_NsdwR-G10dZV4nhCsOnWxR8DD_MrioUCapNrjFQj4GjDZOFyqUjy3WHuNA62Vta5meyoQ5lOCEvmbHDGo9K4BS76xCHcziEF1ljliGKqDxZazo0TXy6mD5eNNXKWthgsqOKjKaYxHTRCZri5H5oshnlY1SwKbXL--hY8FhiuicnVYl3yQDFUhzDoZndvRMzKWF3_ZpbVmpxYlKi1GJakLD3TBigY9DIlEXSK0okUGSwMn0BCZqu3ENqCigs_OEsEFgTF9KeFq7p7BXEGAEVfHGYEj0VVD1H1BLjVAltyn5waIOhzCtR8kf9YPfJExRqApY55IwW3ohEDYnvcU50rdFgfO75okxSysRj2wxwJ-33UNLCJCCg62cg1fYiSrlnMceUjmZsA7jrxNyNcSI4Tw25Yi6dE5EtvTroXvK4iBmA3I0CL0upuGDj5rOV0vanFFP2xHZanDFlPsSNT2DNMPWl-djBGJSV9xkBjiUIqevvK4jZ6cRU966Ml59KSNPj-LPu-hz8-jz9voi7Poix764jz6IgjJo5C5OpoqFN1H2IgHntcJjDJFYEzyWiPKErHHNrWy3vWZpNfCyJjhOy6tw3AJpE6dAYr_JnTjJ-M05_8QDgr3CI6ml5KPk6VIc4s7hxp9Exw3TwZZzJ8I0jZGWLrMo6Hk3dgUS9Sn4MTPA2pLReetr86astPvi8f35XF_1-ja5Blr589YuxhYG0RU_Z5n5t7yzqruvSqDD1oKe9Aco3tzmylpVImvy80dsC0T0thW0KnNxnB0_zTyjegiih4wGIQMzvEG1pG7zQomfLucULeHFvPNxxIbTDQfy6hprLkYgdyIUsjtbcbWQnLbY9Prw3OaLMd522shLR6xZxHovBpBWHOJdU693yUUFyF--7xWFdoGX7A4MFraAsuF2ZfsNCBYkKc86nUU1W9tHhbRKCZZFa0Zd20a5KFK0KgCjVtG9aXTeate36Ro1bi2Kr6gSEOrOi7GEGtGk8cZRQ_604yuFk9hNBlFXCt1ZwpebvosdvwmaXE5T8e5HPXoQeDk5ozAO06d-a1lWIihxAkWVTM6sV4GMYsaGEU5FsLytcJ--RFm0nktJbpiF7RJRX601U88VnOW7zDZNqSw_mxFEfkmAbvaczwEq9LVb1xW7K3CQEGQhrV60Pi6O1WEHMfDNGOhFtm96Bh4hXDjXyE0fDmEkDFsDyiGa0Muovo9QMVm5Y1CNh3D47AtXT0V9suQHl2GxhC5bkKE_DdpbW-050tunE1Vc9SejY_MFC2uXU3eCZh5RaEqyJ8LsEpHAXJ9enR_c1b095fsIHN9ujVC3vVgwtwUjWNk6tA5b6j0aDt6bTJEanIb9fytsGFlOZAx6pcHPTw6fpYtvMaIfhLdt5zvQqs91JHKrMDXump_Se68KQ-m8DQilwOiZ2A48R8FOWZtKbELbmtuFcjmOuDAu5nBefdZgCaveoBGPd3RvRsgZkrRLJbelOHwMri8UY_26a4CJWOaQXLYiTwv-YzAjdowU43hfYHHZd43w0aLfMsDAZrOuUrElZ2vQ7fx7fNzgLBAewpS35t7UElc1z5R6Hw9LGPV_Vmm5nGYx8eBNJNbfkvXfJ6Mlv4VERfRE0X0LtRNIEN2fJKkuTBFLyv20a7TcQDZKRQiKhSWqzrvk0jJYpQHKtrsPdj7W7zy0WUkSENpfQ5jNdJUwX1PUBvmuJnT0Gu5bMoWTGCrsFKz96OG22w4D2Wb05mWNmhY_3TUGxQr9b2bmUM1Bc-BleKOD53-C3_6402FB7zk4Ecuwo9cOmf4GrEsvHjAIQzVZknDF1o9cckv3CMxUxmLCajZmnb2LlKqcTpb8eWtVmteb0xIs_Fi0WrBqF7VyjKLTHSmLrnYcWnwyoNLfe6qWnWBSt1zjTnQ9aDhzTI_iKkuYrQmDdkd4ePmejwz87e18C4J1V6UGLmx9JL2Ct7jhYxSoI_RLbQDhueGZXzmarNZ8OiqMhVdXPkF3sCvlzGqbIm_FtSwLOlBHM1dUxCn0W8d26bVcEjs4MWHX34VqPnfZoBQLy__To-qj5W3r_zUyl99CUj7mwV-5NkeQvang_3RXZIu-ywuQxa_dfy42yU05EMuv20YD78J2slq3oQYRKUR0bHektC_4KHVwdf14iEi9A6m_QIeb97I_HVwB9Bdc6wGeXQjbOZuNrrxXXW8qoOtb-aog61eUG5v8YIUXilg9GrfjUArDqNm4pmk1K4EA88P_hbktIvomHN3O-nKY4O4CkbyMRVYNzdp1Fzq0Ur24Ep2lLdHwD_NjNbFssdzsYzBjGjd_chjV8DY3X4I91PuHt6vUUEtceJlb_8qTtvXQf4tjLBK4zgXq55huXhHLo-7SDu48z5fZN5Bw8XX5EbV-bFM6RhoJtW1d_R4MpZtNsOyetCGp-sA8ifaV0vaibd5r9nLWPUaJKkTP5aTM7i8CY4c6kHnvQQ9vjteLQZ3f-l20P5Gj8vsl9c3gZ_jeZJ2iulghzfQk3ckybXbkdTqo04l6Rbse5FJkQVnsOcuXjW04ioI28X6-nd_c2He3eBrIrSIFbbk3hJ7rf7LM9u5i-qSoka_XJ9g-lZnxQ_Mee6XyZfJ_wE)

The link carries the whole source in its fragment.
