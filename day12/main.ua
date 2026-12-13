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

FindAllCosts ← (|3
  ⊓($MapName|$KnownCosts|$KnownMaps)
  ⨬(|3 # KnownCosts doesn't have the cost - find all costs
    # Overall:
    # map,level,mapname, knowncosts, knownmaps
    # 1. create list of all possible paths
    #    - from map, find edges
    #    - from each edge&level, find start points (out of bounds)
    #    - tuple > 2 everything (try fold if run out of ram)
    # 2. find cost each
    #    - each pair of start->end, use FindCost
    # 3. put into knowncosts
    # 4. return paths&costs
    ◌&sc &p"TODO: implement"?
  | |3 # read from KnownCosts
    ⊙◌°□get
  ) ◡has
  $KnownCost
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
          # Obtain all next level's possible paths
          ⊙FindAllCosts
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
FindCost [[12 ¯0.5] [12 24.5]] "2T"
# FindCost [[12 ¯0.5] [12 9.5]] "1T"
# FindCost [[12 ¯0.5] [14.5 12]] "1T"

◌&sc?
