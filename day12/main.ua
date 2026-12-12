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

Compute ← (|3.2
  # level_name,<map>,<data> -> <map>,<data>'
  ⊸⊢
  ≠@0
  ⨬(|3.2 # Finding distance for 0@
    ⍣(|3 # Use known distance if possible
      ⊃∪get⋅⊙∘
    | |3 # Distance is not known yet
      get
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
