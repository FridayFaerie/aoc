# Experimental!

# &fras"input1"
&fras"input"

Parse ← (
  ≡◇°/$"_\n\n_"°/$"_\n\n\n_"

  ≡(
    °$"Room \"_\":" °⊂
    ⊙(≡(◇⊜∘⊸≠@\n))
  )

  ≡(⊙∘
    ⊙°⊟
    ⊙⊙(⋉"#.")
    ⊃(□₂⊂@R|∪(□₂⊂@0))
  )
  ⊂
)

FindBaseCosts ← (
  °□₂ ⍉
  ⟜map≡°□
  ↘÷₂⊸⧻
  ⊸≡⌟(
    ⤚get
    ÷₂-₁⊸⧻
    ⧅<2 +⊸×A₂
    ≡⌟(
      °⊟
      path(
        |3 ⊙◌
        +A₂¤
        ⟜≡⌟(⬚0⊡)
        ˜▽
      | ≍
      )
      ⍣(⧻⊢|∞)
    )
    [
      [1 1 0 0]
      [1 0 1 0]
      [1 0 0 1]
      [0 1 1 0]
      [0 1 0 1]
      [0 0 1 1]
    ]
    ˜□₂ ˜(˜≡□₂∩⌞▽⊸≠∞)
  )
)

FindCost ← (|4.3
  # "nT", [3 0 2 0], known_costs, known_maps
  ⍣(|4.3 get⋅⊙◌
    ⍤ "TODO: fetch cost for this exact connection" 0
  | |4.3 ∘
    ⊙(-₁⋕⊸⊢
      ⊙⍜⊢(@R◌)
    )
    ⊃(°□get⋅⋅⊙⋅∘
    | ⊙⊙⋅∘
      ⊃(↙₂|↘₂)
    )
    ⊃(⋅⊙∘|∘)
    ◌&sc?
  )

  ◌&sc?
)

Parse
FindBaseCosts
FindCost [3 0 2 0] "1T"

◌&sc?
