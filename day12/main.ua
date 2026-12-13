# Experimental!

&fras"input1"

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
      [[9 18.5][18.5 9]]
      [[9 18.5][9 ¯0.5]]
      [[9 18.5][¯0.5 9]]
      [[18.5 9][9 ¯0.5]]
      [[18.5 9][¯0.5 9]]
      [[9 ¯0.5][¯0.5 9]]
    ]
    ˜(□˜≡□₂∩⌞▽⊸≠∞)
  )
  ˜⟜map
  ≡⊣
  ⊙0
  ⊓($Rooms|$Level|$KnownCosts|$KnownMaps)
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
  ⊙(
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

SolveRoomsCosts ← ⟜∧(|4.3
  # Room, Level, KnownCosts, KnownMaps
  ⊂@R
  ⊃(⊙°□⟜get⊙⋅⋅∘|⋅⊙⊙∘)

  ⊙(|3.3
    # Map,Level,KnownCosts
    # -> EntranceList,KnownCosts,Level
    ⊃(⊙⊙∘|⋅⊙∘)

    # map,level,knowncosts
    # map -> edges, length
    ⟜⧻

    ⊃( # obtain top edge
      ⊢⊙˜∘
      #   edge, level, length, knowncosts
      #   edge,level -> childlist
      ⤙˜(≡⊂°⋕)
      #   level, childlist, length, knowncosts
      #   childlist,knowncosts -> longlist
      ⍜(⋅∪∘)(
        ≡(□◴˜∧(⊂⊙⊂◇°⊟)°△0_2◇≡⊢)get
      )
      #   level, length, longlist
      #   longlist, level, length -> entrances
      #   entrances
      ⤙ⁿ+₁
      ×⇡
      ≡(
        □+¤⊂0⊙°□
      )
      ˜∧(◇⊂) °△0_2
      ▽<0⊢⊸⍉
    | # obtain left edge
      ≡⊢⊙˜∘
      #   edge, level, length, knowncosts
      #   edge,level -> childlist
      ⤙˜(≡⊂°⋕)
      #   level, childlist, length, knowncosts
      #   childlist,knowncosts -> longlist
      ⍜(⋅∪∘)(
        ≡(□◴˜∧(⊂⊙⊂◇°⊟)°△0_2◇≡⊢)get
      )
      #   level, length, longlist
      #   longlist, level, length -> entrances
      #   entrances
      ⤙ⁿ+₁
      ×⇡
      ≡(□+¤˜⊂0⊙°□)
      ˜∧(◇⊂) °△0_2
      ▽<0⊣⊸⍉
    | # obtain right edge
      ≡⊣⊙˜∘
      #   edge, level, length, knowncosts
      #   edge,level -> childlist
      ⤙˜(≡⊂°⋕)
      #   level, childlist, length, knowncosts
      #   childlist,knowncosts -> longlist
      ⍜(⋅∪∘)(
        ≡(□◴˜∧(⊂⊙⊂◇°⊟)°△0_2◇≡⊢)get
      )
      #   level, length, longlist
      #   longlist, level, length -> entrances
      #   entrances
      ⤙ⁿ+₁
      ×⇡+₁
      ⊃⊣↘₋₁
      ⊙(
        ⊸⊣
        ≡(□+⊙°□¤˜⊂)
        ˜∧(◇⊂) °△0_2
      )
      ▽> ⊙(⊣⊸⍉) -₁
    | # obtain bottom edge
      ⊣⊙˜∘
      #   edge, level, length, knowncosts
      #   edge,level -> childlist
      ⤙˜(≡⊂°⋕)
      #   level, childlist, length, knowncosts
      #   childlist,knowncosts -> longlist
      ⍜(⋅∪∘)(
        ≡(□◴˜∧(⊂⊙⊂◇°⊟)°△0_2◇≡⊢)get
      )
      #   level, length, longlist
      #   longlist, level, length -> entrances
      #   entrances
      ⤙ⁿ+₁
      ×⇡+₁
      ⊃⊣↘₋₁
      ⊙(
        ⊸⊣
        ≡(□+⊙°□¤⊂)
        ˜∧(◇⊂) °△0_2
      )
      ▽> ⊙(⊢⊸⍉) -₁
    )
    ⊂₄
  )

  ⊃⋅⋅∘⊙⊙◌
  ˜⍜⊢(°⋕+₁◌)

  ˜(⧅<2)
  ◡≡⌟₃(
    FindCost
  )
  ⊸≠∞
  ∩⌞▽
  □ ˜≡(□₂)
  ˜(⟜insert)
  -₁ $Level⋕⊢
)

Parse
FindBaseCosts
# FindCost [[12 24.5] [12 ¯0.5]] "1T" ◌◌
⍥(
  SolveRoomsCosts
  ⊙+₁
)9

⊙◌◌◌
°□get"9T"
≡°□⊢⊸⍉
≡(≡⊣)
⊃(/↥/↥|∘|/↧/↧|∘)
=₂+⊙(≡/+=)≡/+=
▽
/↧≡°□⊣ ⍉
-₁
