filename ← {0 < ≠ •args? ⊑ •args; "day6.data"}

_FromBase ← {𝕗⊸×⊸+˜´⌽ 0 ∾ 𝕩}

SplitOn ← ((⊢-˜+`×¬)∘=⊔⊢)
Parse ← {10 _FromBase⚇1 '0' -˜ (',' SplitOn ⊢)⌾(¯1⊸⊑) '-' SplitOn 𝕩}

data ← Parse¨ •FLines filename
adjacency ← (↕1+⌈´∾∾data) (>∘⊢∾¨∨´¨∘=¨/¨<∘⊣) < ∾¨ (⊏⊔¯1⊸⊏) ⍉> data
corners ← (2⊸=⟜≠¨/↕∘≠) adjacency

Condition ← {¬(≠⊑𝕩)<(≠¯1⊑𝕩)}
Evolve ← {(⍷ (¯1⊑𝕩) (¬∘∊/⊣)˜ ∾ (⊑𝕩) ⊏ 𝕨)⋈(⊑𝕩)}
diagonal1 ← ¯1 ⊑ adjacency Evolve •_while_ Condition ⟨⊑ corners⟩‿⟨⟩
diagonal2 ← ¯1 ⊑ adjacency Evolve •_while_ Condition ⟨⊑ (corners (∊/⊣) diagonal1)⟩‿⟨⟩

•Out "Part 1: "
•Show diagonal1 (∊/⊣) diagonal2

Merge ← {𝕩 ∾¨((≠𝕩)↑𝕨∾⟨⟨⟩⟩)}
NewCorners ← ((<¬∘∊/⊣)´∘(⥊ 1⊸↑˘)∾(∊/⊣)¨˝∾(<¬∘∊/⊣)˜´∘(⥊ ¯1⊸↑˘))
Extend ← {𝕩 Merge NewCorners 1(-⊸↓≍↓) (<∾ 𝕩) (¬∘∊/⊣)˜¨ (⊑¨((0≠≠¨)/⊢)𝕩) ⊏ 𝕨}

initial ← ((⊢(⋈∘(1⊸⊑)⋈˜0⊸⊑⋈⊣)⊑⟜adjacency) ⊑ corners)‿⟨⊑ corners⟩
grid ← >¯1 ↓ ⊑ adjacency (Extend⟜⊑⋈⊑∘⊢) •_while_ (0⊸⊑≢1⊸⊑) initial

IndexOf ← {(𝕨⊸=/○⥊↕∘≢) 𝕩}
coords1 ← 1 IndexOf grid
coords2 ← 2 IndexOf grid
coords3 ← 3 IndexOf grid
coords2026 ← 2026 IndexOf grid

rcoords1 ← 47‿30
rcoords2 ← 29‿59
rcoords3 ← 56‿35

y1‿y2 ← ∾ coords2 - coords1
y3‿y4 ← ∾ coords3 - coords1
y5‿y6 ← ∾ coords2026 - coords1

x1‿x2 ← rcoords2 - rcoords1
x3‿x4 ← rcoords3 - rcoords1
b ← (x1 - (y1 × x3)÷y3)÷(y2 - (y4×y1)÷y3)
a ← (x3 - y4 × b) ÷ y3
d ← (x2 - (y1 × x4)÷y3)÷(y2 - (y4×y1)÷y3)
c ← (x4 - y4 × d) ÷ y3

x5‿x6 ← ((a×y5) + b × y6)‿((c × y5) + d × y6)

result2 ← rcoords1 + x5‿x6

•Out "Part 2: "
•Show result2


