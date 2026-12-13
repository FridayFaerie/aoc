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
  ˜⟜map
  ≡⊣
  ⊙0
  ⊓($Rooms|$Levels|$KnownCosts|$KnownMaps)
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

  ⊙(
    ⊙˜(⊸∘)

    ⟜(-₁⧻)

    ⊃(⋅⋅⋅⋅∘|⊙⊙⊙⊙∘)
    ⊃(|4 # find entrances from right col
      ⊃⊙⋅∘⊙⊙∘
      ⊙(
        ⊙(
          ˜∘ °⋕
          ≡˜⊂≡⊣
          ⊙˜≡(
            °□
            >₀⊸⧻
            ⨬(□¤0_0
            | ⊢⍉
              ≡(≡⊸⊣°□)
              □◴⊡⊚>⊃⋅⋅∘⊙∘)
          )
          ⊓($RightCol|$RightIns)
          ≡⌟get
          ≡(◇°¤?)
        )
        ⟜+₁
        ⊙(
          ⊸+ ×⌞˜⊂0⟜⇡
          ˜▽ ⊙(/↥⍉≠₀)
        )
      )
      +¤⊂0˜-⊸ⁿ+₂⊙+₁
      ◌&sc?
      [[7 24.5][12 24.5][22 24.5]]
    | |4 # find entrances from left col
      ◌
      ⊃⋅∘⊙∘
      ⊙(
        ≡⊂@0≡⊢
        ⊙˜≡(
          °□ ⊙◌
          >₀⊸⧻
          ⨬(□¤0_0
          | ⊢⍉
            ≡(≡⊸⊣°□)
            □◴⊡⊚<₀)
        )
        ⊓($LeftCol|$LeftIns)
        ≡⌟get
        ≡◇°¤
      )
      ⊸+ ×⌞˜⊂0⟜⇡+₁
      ˜▽ ⊙(/↥⍉≠₀)
    | |4 # find entrances from bottom row
      ⊙(⊃⋅∘⊙∘
        ⊙(
          ≡⊂@0⊣
          ⊙˜≡(
            °□
            >₀⊸⧻
            ⨬(□¤0_0
            | ⊢⍉
              ≡(≡⊸⊢°□)
              □◴⊡⊚>⊃⋅⋅∘⊙∘)
          )
          ⊓($BottomRow|$BottomIns)
          ≡⌟get
          ≡◇°¤
        )
        ⟜+₁
        ⊙(⊸+ ×⌞⊂0⟜⇡
          ˜▽ ⊙(/↥⍉≠₀)
        )
      )
      +¤⊂0˜-⊸ⁿ+₂⊙+₁
    | |4 # find entrances from top row
      ◌
      ⊃⋅∘⊙∘
      ⊙(
        ≡⊂@0⊢
        ⊙˜≡(
          °□ ⊙◌
          >₀⊸⧻
          ⨬(□¤0_0
          | ⊢⍉
            ≡(≡⊸⊢°□)
            □◴⊡⊚<₀)
        )
        ⊓($TopRow|$TopIns)
        ≡⌟get
        ≡◇°¤
      )
      ⊸+ ×⌞⊂0⟜⇡+₁
      ˜▽ ⊙(/↥⍉≠₀)
    )
    $Entrances ⊂₄
  )

  ⊃⋅⋅⋅∘⊙⊙⊙◌
  ˜⍜⊢(°⋕+₁◌)

  ˜(⧅<2)
  ◡≡⌟₃(
    FindCost
  )
  ⊸≠∞
  ∩⌞▽
  □ ˜≡(□₂)
  ˜(⟜insert)
  -₁ $Levels⋕⊢
)

Parse
FindBaseCosts
# FindCost [[12 24.5] [12 ¯0.5]] "1T" ◌◌
⍥(
  SolveRoomsCosts
  ⊙+₁
)2

⊙◌◌◌
°□get"2T"
≡°□⊢⊸⍉
≡(≡⊣)
⊃(/↥/↥|∘|/↧/↧|∘)
=₂+⊙(≡/+=)≡/+=
▽
/↧≡°□⊣ ⍉
-₁

◌&sc?
