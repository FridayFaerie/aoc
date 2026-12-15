# Experimental!
&fras"input"

Parse ← (
  °/$"_\n\n_"
)

ParseRegion ← (
  ⊜∘⊸≠@\n
  ↘₁ ↘₋₁
  ⋉"#.@S"
  ≡⌞⊜∘ ¬ /× ⊸=0
)

SolvePath₁ ← (
  ⍉
  ≡(
    ⍉
    ♭⊸(⊚=2)
    path(
      +A₂¤
      ⤚≡⌟(⬚0⊡)
      ▽↧₁
      ◌⊸△
    | =₃⊡
    )
    -₁⧻⊢
    /+
  )
)

FindValue ← (⬚0⊡⍉⊂⊙⍉⇡⊸⧻)

SolvePath₂ ← (
  ⍉
  ⊸(⊚=2)
  ⍉ ↘₁ ⍉
  path(
    ≡(◡+A₂¤)
    ⍜⊙(◌◌)(
      ⍉
      ≡⌟(FindValue⍉)
      ↧₁
    )
    ⍜∪∘(×⊙⍉)
    +
    ⍉₂
  | /×=₃FindValue
  | |2 /↥ /+⍉ - ⊙(¤-₁↘₁△)
  )
  ⧻⊢
  -₁
)

SolveRegion ← (
  ParseRegion
  SolvePath₂
  /+
)

Parse
≡(⊸&p SolveRegion °□)
/×
