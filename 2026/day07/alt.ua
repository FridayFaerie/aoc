# Experimental!

$ A is at 10606,13707
$ B is +17,-161 from A
$ C is -91,+60 from D
$ E is at 10379,13888
$ G is +0,-0 from H
$ SHOVEL is between F and C
$ F is at 9960,13817
$ D is between E and B

# &fras"input"

~Statement {Names Factor Value}

Parse ← ⊜(
  ⍡(Statement□⊙([1]⊟∩⋕)⍩°$"_ is at _,_"
  | Statement˜⊙[1¯1]˜⊙(⊟∩□)⊙(⊟∩⋕)⍩°$"_ is _,_ from _"
  | Statement⊙([¯2 1 1][0 0])□₃⍩°$"_ is between _ and _"
  )
)⊸≠@\n

ReduceStatement ← |3.2 (
  ◡(≡⌟has ⊙(◌◌◌))°□₃

  ⊸⧻
  ≠₁
  ⨬( # 1-statement
    ⍜⊙⊙◌insert⊙÷◌
  | # 2/3 -statement
    ⊃(/+|/+¬|∘)
    +×₂ ∩(=₀)

    ⨬( # some known
      ⊃(∩⌞▽¬|∩⌞▽)
      ⊙⊙(∧+¯˜×⍜⊙(◌◌◌)⊸get)

      # must I do this - can I convert all {"X"} to □X somehow
      =₁⊸⧻
      ⨬(∘|□°□₁)

      ⊂¤Statement
    | # all known
      ◌◌◌◌
    | # all unknown
      ⊂¤Statement◌
    )
  )
)

Parse
⊙(map{}[])
⍥(
  ⊙{}
  ∧(ReduceStatement)
)29
# ◌
# get"SHOVEL"
