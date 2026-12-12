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
    +₁
    [
      [[2 4.5][4.5 2]]
      [[2 4.5][2 ¯0.5]]
      [[2 4.5][¯0.5 2]]
      [[4.5 2][2 ¯0.5]]
      [[4.5 2][¯0.5 2]]
      [[2 ¯0.5][¯0.5 2]]
    ]
    ˜□₂ ˜(˜≡□₂∩⌞▽⊸≠∞)
  )
)

FindCost ← (|4.3
  # [[3 0] [2 0]], "nT", known_costs, known_maps
  ⍣(|4.3 get⋅⊙◌
    ⍤ "TODO: fetch cost for this exact connection" 0
  | |4.3 ∘
    ⊙(-₁⋕⊸⊢
      ⊙⍜⊢(@R◌)
    )
    ⊃(°□get⋅⋅⊙⋅∘
    | ⊙⊙⋅∘
    )
    ˜°⊟
    path(
      |5.2 ?⊙◌
      # Convert current coordinates to next level's coords
      # Obtain all next level's possible paths
      # Convert back to local coords
      [1] [[25.5 12]]
    | ≍
    )
    ◌&sc?
  )

  ◌&sc?
)

Parse
FindBaseCosts
FindCost [[¯0.5 12] [25.5 12]] "1T"

◌&sc?
