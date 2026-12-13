# Experimental!

# $ ..........
# $ .|.F..|...
# $ ..|....-..
# $ ...L.F-..J
# $ L...#...-.
# $ .....-...|
# $ ..7#L..|..
# $ |.........
# $ ..||..-.-.
# $ ..........

&fras "input"

Parse ← (
  ⊜(⋉"#.|-LFJ7"°□)⊸≠@\n
  [ ¯1_¯1_¯1_¯1 # obs
    0_0_0_0     # unknown
    1_1_¯1_¯1   # vert
    ¯1_¯1_1_1   # horiz
    1_¯1_¯1_1   # topright
    ¯1_1_¯1_1   # bottomright
    1_¯1_1_¯1   # topleft
    ¯1_1_1_¯1   # bottomleft
  ]
  ˜⊏
)

ConvertToCool ← ≡₁(
  /+×˜ⁿ3⇡4
  ⍡( # convert to cool
    @║⍩°¯32
  | @═⍩°32
  | @╔⍩°20
  | @╗⍩°¯16
  | @╚⍩°16
  | @╝⍩°¯20
  | @•⍩°¯40
  | @ 
  )
)
ConvertToTime ← ≡₁(
  /+×˜ⁿ3⇡4
  ⍡( # convert to time
    2⍩°¯32
  | 3⍩°32
  | 5⍩°20
  | 7⍩°¯16
  | 11⍩°16
  | 13⍩°¯20
  | 0
  )
)
ConvertToGrid ← ≡₁(
  /+×˜ⁿ3⇡4
  ⍡( # convert back to readable
    @|⍩°¯32
  | @-⍩°32
  | @F⍩°20
  | @7⍩°¯16
  | @L⍩°16
  | @J⍩°¯20
  | @#⍩°¯40
  | @.
  )
)

SolveConstraints ← ++++ ⊸⊃(
  # right is connected
  ⊏3 °⍉
  °⍉ ⊂¯1↘₋₁ ⍉
  ×¤¤[0 0 1 0]
| # left is connected
  ⊏2 °⍉
  °⍉ ˜⊂¯1↘₁ ⍉
  ×¤¤[0 0 0 1]
| # bottom is connected
  ⊏1 °⍉
  ⊂¯1 ↘₋₁
  ×¤¤[1 0 0 0]
| # top is connected
  ⊏0 °⍉
  ˜⊂¯1↘₁
  ×¤¤[0 1 0 0]
)

CalculateTime ← (
  ⊞+ +₁ ⊙(×₁₀₀₀⇡) ⇡ °⊟₂ ⊸△
  /+♭ ×
)

FindNext ← (
  ◡⊡
  ˜⊏[¯1_0 1_0 0_¯1 0_1]⊚↥₀
  ⊸+⊙¤
  ⍜(⋅⊙⋅∘)(˜∘)
  ♭ ▽⤚(¬≡≍)
)

ForbidNearby ← (
  ⟜˜∘
  ⊙⊙(¤[¯1 ¯1])
  ⍢(FindNext|≠₀⧻)
  ˜♭◌
  ⍜⊙◌(
    ⊸˜-
    ⍡( # convert to forbidding
      [¯1 0 0 0]⍩°[¯1 0]
    | [0 ¯1 0 0]⍩°[1 0]
    | [0 0 ¯1 0]⍩°[0 ¯1]
    | [0 0 0 ¯1]⍩°[0 1]
    | [0 0 0 0]
    )
  )
  ⍜(⊙˜⊡)(+)
)

SolveNearbyConstraint ← (
  ⊸(⊚≡₁(=₁/+=₁))
  ∧(ForbidNearby)
)

SolveAllConstraints ← (
  ¯1 ¯2
  ◌◌ ⍢(
    ◌
    # &p◡((⊂"\x1b[2J\x1b[H")/$"_\n_"ConvertToCool◌)
    ⊙(
      ↧₁↥₋₁ SolveConstraints
      ↧₁↥₋₁ ≡₁(⨬(∘|+⊙×₈¯⊸/+)<₃/+⊸=₀)
      /+♭⊸=₀
    )
  | ≠)
)

P₂ ← (
  ⊙0
  ⊸(/+=₀♭)
  ⍢(⊙⊙◌
    ˜∘
    SolveNearbyConstraint
    SolveAllConstraints
    ⊸(/+=₀♭)
  | ∪(≠₀-)
  )
  ⊙◌◌
)
P₁ ← (SolveAllConstraints)

Part! ← (
  Parse
  ^
  ⨬(P₁|P₂)-₁
  ConvertToTime
  CalculateTime
)

Part!2
