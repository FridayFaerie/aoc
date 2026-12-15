# Experimental!

# "SHOVEL"
# $ A is at 10606,13707
# $ B is +17,-161 from A
# $ C is -91,+60 from D
# $ E is at 10379,13888
# $ G is +0,-0 from H
# $ SHOVEL is between F and C
# $ F is at 9960,13817
# $ D is between E and B
# $ 

"X"
&fras"input"

Parse ← (
  ↘₋₁ °/$"_\n_"
  ◴ ⊸(
    ⊙{}
    ∧◇⍡(
      ⊂□⊙◌⍩°$"_ is at _"
    | ⊂⊙⊂∩□⊙◌⍩°$"_ is _ from _"
    | ⊂⊟₃∩₃□⍩°$"_ is between _ and _"
    )
  )
  ⊂ ⍚⊃(⊂@1|⊂@2)
  °□₄ ⊏[3 2 1 0] □₄ [] °△ ⊟0⊸⧻
)

Equals ← (
  ⍜⊙◌(
    ⤙˜⋉□
    ⊙(
      °⊚
      ⬚0⊂
    )
  )
  ⍜⊙(◌◌)(⊂⋕)
)

From ← (
  ⊃(⊂|∪⊂)
  ⊃(˜⋉□⊙◌◌|˜⋉□⊙(◌◌)|⋅⋅⊙⊙⊙∘)
  ¯ ∩(°⊚)
  ⬚0+
  ⍜⊙(◌◌)(⬚0⊂)
  ⍜⊙(◌◌)(⊂⋕)
)

Between ← (
  ⊃(⊂|∪⊂|∪∪⊂)
  ⊃(⋅⋅(˜⋉□)|⋅∪(˜⋉□)|∪∪(˜⋉□)|⋅⋅⋅∘)
  ∩₃°⊚
  ⊙⊙×₋₂
  ⬚0(++)
  ⍜⊙◌(⬚0⊂)
  ⊙⊙(⊂0)
)

Main ← (
  ∧(|4.3
    ◇⍡(
      Equals⊂@1⊙⊙(Equals⊂@2)⊃(⊙∘|⊙◌) ⍩°$"_ is at _,_"
    | From@1⊙⊙⊙(From@2)°□₆⊏[0 3 1 0 3 2]□₄⍩°$"_ is _,_ from _"
    | Between@1⊃(⊙⊙∘|Between@2) ⍩°$"_ is between _ and _"
    )
  )
)

MatrixMultiply ← ≡⌟(/+×)
MatrixInverse  ← ⌝(⊞(/+×) ⊙⍉) ⟜(˙⊞=⇡⧻)

FindPseudoinverse ← (
  ⟜⍉
  ⊸MatrixMultiply
  MatrixInverse
  ˜MatrixMultiply
)

Parse
Main
map ⊙(⁅ MatrixMultiply FindPseudoinverse)

&p $"_,_" ˜(∩⌟₂(get⊂) @1 @2)
