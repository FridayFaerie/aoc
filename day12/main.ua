# Experimental!
&fras"input"

Parse ← (
  ≡◇°/$"_\n\n_"°/$"_\n\n\n_"

  ≡(
    °$"Room \"_\":" °⊂
    ⊙(≡(◇⊜∘⊸≠@\n))
  )

  ≡(⊙∘
    ⊙°⊟
    ⊃(⊂@R|⊂@0)
    ⍜⊙◌(map⊓□¤)
    ⍜⊙◌(map⊓□¤)
    ⊂
    □
  )
  /◇⊂
)

FindPathCost ← (|3
  path(
    |3.2 ⊙◌
    /↥⊸<₀
    ⨬(|2.2 # not edge
      # ⊃(⌊|⌈|∘)
      ¯×₂˜⊸-⊸⌊

      ?
      ⍤ 0 0
    | |2.2 # edge
      # `1 -> 0.5
      # `2 -> 2.5 (-0.5 len)
      ⊙⊸⧻
      ⍜(▽)(⊸-0.5◌) ⊸=₋₂
      ⍜(▽)(0.5◌) ⊸=₋₁
      ¤ ⊙⊸⇡
      ≡(⍜▽(◌)⊸=₀⊙∘)
      ⊙⍥1
      ˜∘
    )
  | ≍
  )
  ⍤ 0 0
)

CalculateDistance ← (|1
  # map(in distances) -> data
  # right, bottom, left, top
  [
    [0 1]
    [0 2]
    [0 3]
    [1 2]
    [1 3]
    [2 3]
  ]
  ˜⊏[0_¯2 ¯2_0 0_¯1 ¯1_0]
  ≡⌟(
    °⊟
    FindPathCost
    ⍤ 0 0
  )
)

FindDistance ← (|3
  # level, map, <data> -> data
  ↥₀-₁
  °⋕
  ˜≡₀˜⊂
  ≡⌟≡⌟get
  CalculateDistance
)

Compute ← (|3.2
  # level_name,<map>,<data> -> <map>,<data>'
  ⊸⊢
  ≠@0
  ⨬(|3.2 # Finding distance for 0@
    ⍣(|3 # Use known distance if possible
      ⊃∪get⋅⊙∘
    | |3 # Distance is not known yet
      ⋕⊸⊢
      ⊙get
      FindDistance
    )
  | |3.2 # Finding distance for R@
  )
  ⍤0 0
  1 2 3 4
)

(|1.0
  Parse
  ⊙(map{"0." "0#"}[[1 1 1 1 1 1][0 0 0 0 0 0]])
  Compute "0T"
)
