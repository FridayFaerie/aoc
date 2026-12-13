# Experimental!

$ ..........
$ .|.F..|...
$ ..|....-..
$ ...L.F-..J
$ L...#...-.
$ .....-...|
$ ..7#L..|..
$ |.........
$ ..||..-.-.
$ ..........

# $ ...
# $ ...
# $ ...

# &fras "input"

Parse ← (
  ˜⊂⟜⊂⍥(@#)⧻⊸⊢≡(˜⊂@#⊂@#°□)°/$"_\n_" # add padding
  ⋉"#.F-L7|J"
  ⊙°△⟜△
  [ ¯1_¯1_¯1_¯1 # obs
    0_0_0_0     # unknown
    1_1_¯1_¯1   # right-down
    1_¯1_1_¯1   # right-left
    1_¯1_¯1_1   # right-up
    ¯1_1_1_¯1   # down-left
    ¯1_1_¯1_1   # down-up
    ¯1_¯1_1_1   # left-up
  ]
  ˜⊏
)

ConvertToCool ← ≡₁(
  /+×˜ⁿ3⇡4
  ⍡( # convert to cool
    @║⍩°20
  | @═⍩°¯20
  | @╔⍩°¯32
  | @╗⍩°¯16
  | @╚⍩°16
  | @╝⍩°32
  | @•⍩°¯40
  | @ 
  )
)
ConvertToTime ← ≡₁(
  /+×˜ⁿ3⇡4
  ⍡( # convert to time
    2⍩°20
  | 3⍩°¯20
  | 5⍩°¯32
  | 7⍩°¯16
  | 11⍩°16
  | 13⍩°32
  | 0
  )
)
ConvertToGrid ← ≡₁(
  /+×˜ⁿ3⇡4
  ⍡( # convert back to readable
    @|⍩°20
  | @-⍩°¯20
  | @F⍩°¯32
  | @7⍩°¯16
  | @L⍩°16
  | @J⍩°32
  | @#⍩°¯40
  | @.
  )
)

Compute ← (
  ⊃(
  | ↻0_1 ≡₁⊏₂  # cell on the right
  | ↻1 ≡₁⊏₃    # cell on the bottom
  | ↻0_¯1 ≡₁⊏₀ # cell on the left
  | ↻¯1 ≡₁⊏₁   # cell on the top
  | ∘)
  ⊃⊙⊙⊙⊙∘⊙∘
  ⍜⌵↧₁ +≡≡⊂₄
  ⍜⌵↧₁ ≡₁(⨬(|+¯⊃/+×₈)<₃/+⊸=₀)
  ⊸⊙(
    ⊃(↻0_¯1∪×|↻¯1⋅×)∩↥₀
    ⊙⊸≠₀
  )
)
Parse
Compute
# ⊸(&p/$"_\n_"ConvertToCool)
