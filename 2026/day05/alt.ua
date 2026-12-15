# Experimental!
$ [bksp] [9] [oct] [*6] [8] [/2] [*7] [1->9] [0->5]
# $ [9] [*9] [/2] [1->9] [oct] [bksp]
# $ [9] [bksp]

Type ← ⊚⊂¬⊸/+˜∊"bo*/>"
Parse ← ⊜(
  ⊙□⊸Type↘₁↘₋₁
  ⊟⨬(
    2⋕       # append
  | 1 10     # bksp (div 10)
  | 4 8      # oct
  | 0⋕↘₁°□   # mul
  | 1⋕↘₁°□   # div
  | 3⋕⊂⊃⊢⊣°□ # replace
  )
)⊸≠@ 

CallFunctions ← ˜≡⌟(
  °⊟
  ×⊸<₁₀₀₀₀⨬(
    ×
  | ⌊÷
  | +⊙×₁₀
  | ⋕ ⍜⊙⊜∘˜≡⋅∘ ⊃⊣(⊸⚇⊢) ⬚⌞@0↙₂ ∩°⋕
  | /(+×₁₀)⇌♭⍢(⊃(⊙⌊⊙÷₈|⊂⊙◿₈)|≠0◌)[]◌
  )
)

F ← (
  ▽¬◡˜∊ # Remove seen-before numbers
  ⟜⊂
  ⍜∪∘(⊸≡⌟(CallFunctions))
  ◴♭
)

P₁ ← /+ ◴⊙◌⊂ ⍥F3 [0] [] Parse ⊂"[*1] "
P₂ ← /+ ⊙◌◌ ⍢(F|>0⧻) [0] [] Parse

⊃P₁P₂
