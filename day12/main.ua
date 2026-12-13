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
    ˜(˜≡□₂∩⌞▽⊸≠∞)
  )
  ˜map
)

ToLocalCoords ← (|3.3
  ⊓($Coords|$Map|$Level)
  ⊙⊙(
    ˜ⁿ⧻
  | +₁)
  °⊂
  ◡⨬(⌊|⌈)
  ⊃⋅⊙∘(⤚×⌊⊸˜÷⊙⋅⋅∘)
  ⊙⊸˜-
  ⊂
  ⊙˜∘
  ⊓($LocalCoords|$GlobalChunk|$RelativeCoords)
)

FindAllCosts ← (|3.2
  ⊓($Coords|$Map|$KnownCosts)
  ◡⋅has
  ⨬(|3.2 # KnownCosts doesn't have the cost - find all costs
    ⍤ "TODO" 0
  | |3.2 # read from KnownCosts
    ↘₁
    ⊙get
    ⊸⊙(⊢⍉)
    ≡⌞˜(⊙□/↥⊙▽⟜¬⤚≡⌟≍°□)
    ∩⌞▽
    ⍜⊙(⊢⍉)⊙◌
    ≡(◇(⊂¬/↥⊸<₀♭)°⊟)
    ˜≡°□
  )
  ⊓($Costs|$Neighbours)
)

FindCost ← (|4.3
  # [[3 0] [2 0]], "nT", known_costs, known_maps
  ⊓($StartEnd|$NumberRoom|$KnownCosts|$KnownMaps)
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
    ⊂/+⊸<0
    path(
      |5.2 ⊙◌
      ?₂
      # Convert current coordinates to next level's coords
      ⊃ToLocalCoords⋅⊙∘
      ⊃⊙⊙⋅⊙⊙∘⋅⋅∘
      ⍣(|6.2 # evil try - todo someday
        ⊙(˜(⊂°⋕)⊡)
        # Obtain all next level's possible paths
        FindAllCosts
        # Convert back to global coords
        ⊙≡⌟(⬚⌞0+)
      | |6.2 [] °△ 0_3
      )
      # ◌&sc?₂
    | ≍↘₁
    )
    ◌&sc?
  )

  ◌&sc?
)

Parse
FindBaseCosts
FindCost [[12 ¯0.5] [12 24.5]] "1T"

◌&sc?
