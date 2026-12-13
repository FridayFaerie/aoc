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
    °□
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
      [[2 4.5][4.5 2]]
      [[2 4.5][2 ¯0.5]]
      [[2 4.5][¯0.5 2]]
      [[4.5 2][2 ¯0.5]]
      [[4.5 2][¯0.5 2]]
      [[2 ¯0.5][¯0.5 2]]
    ]
    ˜(□˜≡□₂∩⌞▽⊸≠∞)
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

FindPossiblePaths ← (
  ⊓($MapName|$KnownCosts|$KnownMaps)
  ⊓($PathList|$KnownCosts)
)

FindPaths ← (|2.2
  ⊓($Coords|$KnownCost)
  ↘₁
  =₀◡⋅⧻
  ⨬(⊸⊙(⊢⍉)
    ≡⌞˜(⊙□/↥⊙▽⟜¬⤚≡⌟≍°□)
    ∩⌞▽
    ⍜⊙(⊢⍉)⊙◌
    ≡(◇(⊂¬/↥⊸<₀♭)°⊟)
    ˜≡°□
  | [] °△ 0_3)

  ⊓($Costs|$Neighbours)
)

FindCost ← (|4
  # [[3 0] [2 0]], "nT", known_costs, known_maps
  ⊓($StartEnd|$MapName|$KnownCosts|$KnownMaps)
  ⍣(|4 get⋅⊙◌
  
    ◌&sc &p"TODO: fetch cost for this exact connection"?
  | |4 ⊙(
      -₁⋕⊸⊢
      ⊙⍜⊢(@R◌)
    )
    ⊃(°□get⋅⋅⊙⋅∘
    | ⊙⊙⋅⊙∘
    )
    ˜°⊟
    ⊂/+⊸<0
    path(
      |6.2 ⊙◌
      # Convert current coordinates to next level's coords
      ⊃ToLocalCoords⋅⊙∘
      ⊃⊙⊙⋅⊙⊙⊙∘⋅⋅∘
      ⍣(|7.2 ⊙⊡
        ⍩(
          ⊙(˜(⊂°⋕))
          # Find all costs
          ⊙(⊙◌°□get)
          FindPaths
          # Convert back to global coords
          ⊙≡⌟(⬚⌞0+)
        )
      | |0.2 [] °△ 0_3
      )
    | ≍↘₁
    )
    ◌
  )
  -₁
)

Parse
FindBaseCosts
FindCost [[12 ¯0.5] [12 24.5]] "1T"
# FindCost [[12 ¯0.5] [12 9.5]] "1T"
# FindCost [[12 ¯0.5] [14.5 12]] "1T"

◌&sc?
