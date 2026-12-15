# Experimental!

2026
&fras"input"

# $ acc = acc + 48 if acc < 460
# $ acc = 2109 - acc if acc > 1055
# $ acc = acc + -8 if acc > 1554
# $ acc = 4773 - acc if acc > 2385
# $ acc = acc + 1 if acc > 2380
# $ acc = 4765 - acc if acc < 2382
# $ acc = acc + -1 if acc < 2384
# $ acc = 4769 - acc if acc < 2385

# 0
# $ acc = acc + 500 if acc < 1

Parse ← ⊜(
  ⍡(⊙(
      ⊙(⋕↘₂)⊸(=@<⊢)
    )⍩°$"_ if acc _"
  | ⊙(2 1)
  )
  ⍡(1⋕⍩°$"acc = acc + _"
  | ¯1⋕⍩°$"acc = _ - acc"
  )
  □₄
  ⊏[2 3 0 1]
)⊸≠@\n

P₁ ← ∧(|2
  °□₄
  ⍜⊙⊙(◌◌)(
    ⨬(⊸>|⊸<|1◌)
  )
  ⊃(⋅⋅∘|⊙⊙◌)
  ⨬(◌◌|+˜⊙×)
)

Parse

JoinRanges ← (|2
  ⊂
  # [range],[range] -> [range]
  ≠₀⊸⧻
  ⨬(∘
  | ⍆
    ¤ °⊂

    ⍢(⊙°⊂
      ⊃(↘₋₁|⊣)
      ⊂ ⊙(
        ≤₀-◡⊓⊣⊢
        ⨬(⊂¤
        | # merge
          ⊃↧↥
          ⊂⊓⊢⊣
        )
      )
    | ≠₀⋅⧻)
    ⊙◌
  )
)
ActOnRange ← (|3
  # action,[range] -> [range]
  ⊙-
  ≠¯1
  ⨬( # mult range by -1
    ≡⇌+₁¯
  | ∘
  )
)
TestRange ← (|3
  # test,[range] -> [range that passes]
  ≡⌞₂(|3
    # test,range -> range that passed
    ⨬(|2 # gt
      +₁
      ⍜⊙⊢↥
    | |2 # lt
      ⍜⊙⊣↧
    | |2 ⨬([0 0]◌|∘)
    )
  )
  ▽>₀⊸≡/-
)

Part₂ ← (
  ⇌
  # ⊙(¤[0 100])
  ⊙(¤+⇡2)
  ∧(|2
    # test, action, [range]
    °□₄

    # fork: keep test (action [range]),keep not test [range]
    ⊃(TestRange ⊙⊙ActOnRange
    | ⊙⊙(◌◌)
      ⨬(1+₁
      | 0-₁
      | 2¬
      )
      TestRange
    )
    JoinRanges
  )
)

Part₂
◴
/+≡(/-)
# ≡&p

# 181611556387898
# 181611556411290 is too long
