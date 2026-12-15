┌─╴Day₄
  &fras "input2"
  Match ← ⨬(¯1|↥|⨬¯1∘⊸=) ↧₂+1◡↧
  Check ← <0/↧ /Match

  Chunk    ← ⬚0⧈⌞∘
  CheckRow ← Check Chunk # Returns 0 when row is satisfied
  SolveRow ← (
    ⍢(?+₁|CheckRow) 1
    ⊙◌
  )
  P₁ ← (
    ⊗"?roygbv"
    ⊜SolveRow ⊸≠7
    /+
  )

  ┌╶╶test
    ⍤⤙≍ 10 P₁ $ rgbrgbrgbr
              $ ?rv
              $ o??v???y
    ⍤⤙≍ 2 P₁ $ ?rv
    ⍤⤙≍ 5 P₁ $ o??v???y
    ⍤⤙≍ 4 P₁ $ ??bg?v??
    ⍤⤙≍ 1 P₁ $ ??b?????
    ⍤⤙≍ 1 P₁ $ ???
    ⍤⤙≍ 3 P₁ $ rgb
  └╶╶

  P₁
└─╴
