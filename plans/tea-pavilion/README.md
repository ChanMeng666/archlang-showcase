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

- **The approach.** Guests come in at the gate from the street, wait on a bench between two pines,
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
window fixed    on r_tea.bottom at center width 2400 sill 300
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

[Edit this plan live](https://playground.archlang.uk/#z=pVhbbxs7Dn73ryCSh6aoa8z4ljiLLFAcFPuyCxRng02CojDkGdqjzVialTQe5xz0vy9Iaa520gCnD6mlET-SHymK0iXco4Bv4iBzqdUtCNgJk6KCIkzBVhtwKMagFQioRJ5jCk5XCnLtJqPL0SV8UaCN3EklckjRyp0ag9IOBBgUeQM1gfsMYVPKPJVqB9KC3Ys8J-CiNIW2eAtaIczhCHPYk9bRJRit92MQKoUNZlKlIB24DHnegsuEA4vmgCDdGAQUBgthhCPTgygc0Dq5KXNkGAEPv03ggQRdhqPLYDLYAlVqQToLthAJkl3Ssi5RFEaLJGN5mjhIrLzv_yjROguJ3iNIBR4UdsIhbI3e88g6g-jGUAnpCJXmNqiSDEqVouFxIRVa72ditLXBtj391Aqsw6Ig1qzTCi047e2oPRtDlaFBsJnGYI3ebj3jDgVTAbpAZQGFJSucBqL3gEaoVHQsSRELQHGozRGQ6woqqVJdkYtMkC5dxskAWyP26GkqtErHYNFBw22Gcpc50Fuweo8U3WeFmEu187Zl2jqotHm2LV3DEIbAj6GSLmP1lH2p1mZ0CVIFKhovBedIuwh06Wq-fHJPRkUuFFx0U_8C_hwBlIok9_sRwM7IFBbRCKAQBRr4MoVcqNQmosARgE1EjhDf8gqljcugLHg-w5RSjfNzBJDjDlU6ok_SIWuBkBFejicy3EtbcAjbyY0uVSrMC1xFY4g-wtU0iqL-z3geRTRsfo4AfpKyS_j8F__5WAR6GPF3DoY-ogVTKuKUMyBB5QzFFO0tzKII9nviHA1_tmOI_VwhjJMUVTthXhw8RgB3sFhEEfT-XbLuCq2DLe_Erd9HaA4y6VLr4P6RIFbRKYTfEL3UsE4YV0s-sXIirYb6-iVMnLOmAaG69b9SGAxiXx_v4Y78Jtr9ivTOrKsEgPbB1WM0hqfoYwNn5R8I8SKKjhRDyMUGc7h4-O2irxVKixaqBLY5JbGTOfbwUbkaHz4xXlDD-ATdw_9PXSkuevgUupeggktLTwftxI4P8Ilxax2zoQ_fBhv3wut4li7JUL3mCBHLSu4fzxBFQTny36DkPsThok9ULg9UHmsd-w0aigdnoC8t_sDAo0MjteGwNRlJKep3DRUlLn7-LDJab0EfQmn0EM0h4EvnGJZ1fltf_b3SUHJ8bRAqZXjOaQKgotQIpJg8f7CA6Q5rMa7StJBL7cQztoVC5y87rTjqn-F64ePCvz4Sg_CJufoE8eod37oTHweYvW9tReGSam99NeWz7wNU4oUOhqaAs8tj_kn1_cOgtvvYE9gIfIWW6V269qlIqUM_J05z6lFxoUoiU5fRNgdbcfOgKmHSnjxvOLC55O5ig65CDGBMJG9J4SjUUciIdZWwHo9-w5WgBeTEfBOQVhDirEV0KN6A5OPuDKTfaD3MjpX09Q1QKovgieOVG-0cnYOO-epi5Lh1LUigUpfuhEtKSIBdLv7AdF2byxrIP8Nn-jA4s6jeQ5wnvmGwdZxD_7CVR0wpTg1Ya20PbTonA2Wec2Vt5BNhcU8BaORDnkxX_Rh0XI2nXQQncweNBb0EWNQqqZq-pnNI5KoRin8h1Ho6nb0emD5ey-e2NEq60uDtyXEk8j3lFe4L9_I337DmiT7Q7stTCwJsYnSeh25um-sKTR2XBhYSrazOce3EhjrlnZDKug7Jerul1o4T059h8yg6UphkiEUPjorgWhj3HqRVFB0Xr-BQR7tOxEYq7GJRiQiEnho2jaLjrAZE5fqGJR2YKvHc1xiz2p0q6QlthKXuvivX8WT5ipR1FIVWqtnIHTm2eBlFxwaEVg0iU_LOeB0oXvR8fx2qLAo0Z-j8BWBD5glgONzXVqrnN_CmDd7NiX2ds0XuUVnqEG973ae_TnYaePhKt7Fckq5S2dBuUq84rpvOdmpS5zp1aw-PcAff-aSL6aSjpqN7NC6iH-QfFUIyMZpMpqFnT-Uerh4ev8sf_fNxEX38_Hf-QKPTjw2lvm7_HAWovtZwVge01r5mtpMztStP5MpTd6lv0IYmvOlRq-rh6bv80ddOU-xVo_6678QZQ4fmn-Vi3q1tf_mW4rOi6d_qO21lRGF71fKDHTRWYGVKF932-svNH_VbunT1gbjzByL_aTqwV-PX_7R8x7fuhF9yhr63vp0gn1nAIW9uA8zQxdBNusFDJWjnNH7GEd8t4mjFN814FoYLP1ze8DD299D4ZsbDaRy-Lnk4m_nh1MvO5n4YxX7xIuqb902r9MS2nREHzCH815q3mHoQD7man45WN37kV_pR0PS7eMY0YJ5o5MeXXFSq1cbuzDz6IjoZrLxjN_OTQRz50Wp5ZhT46A6Cff_S1p7Y9SJMyrVR7fq3s042-Fsg3dCI3iHCBtO1AnoFcTWId2AZ1bLxnI732F-PT4RtXzjuOenl6Qba9oT3nWe0W34f8-9hvg9WSTb-5RvXpHfw-D2_5pc2b0J4GmlPrdD4dc9jr2EdNLAcX4biWWM4NSPx8h2S1HKOYRo1dDNjq3dIXi8WfUnWuRhI-idCWr_0ihoT54szyxOt5Ja6BAdXvAlnnVgS_vwtgeVAYlmzwNH7t7e9ucbVFTalR7YQJ__6V1-Om_Qw9IgVrsUOzeTXAfFHmN-mDTtDWukBzS-fs7M3bebS1eE4HXq70WWeBm_j5TS428uXoY6eyDUzNI8bkdDIvKGEJa5n_S1xMxQR-43WIRX9m951T8csGmZUZsoNC6xWvvbO3qSqXR9f--rccXx1xqSOgN_W8SI63VgjACddXj9pFkb_FxM3eFX1fYYRlVpvXuDii0myfwq1u-Ae4ufo_w)

The link carries the whole source in its fragment.
