filename ← {0 < ≠ •args? ⊑ •args; "day8.data"}

_FromBase ← {𝕗⊸×⊸+˜´⌽ 0 ∾ 𝕩}

data ← 6‿16‿17 ↓¨ •FLines filename
seed ← ⊑ data
start ← 10 _FromBase '0' -˜ 1 ⊑ data
length ← 10 _FromBase '0' -˜ 2 ⊑ data

Extend ← 1↓⊢∾⌽∘↑
n ← ⌈ 1 + √ 2 × start + length - ≠ seed

result1 ← length ↑ (start - n + 1)↓ seed Extend´ ⌽(1 + ↕n)

•Out "Part 1:"
•Out result1

n2 ← ⌊ √ 2 × ((10 ⋆ 14) + start - ≠seed)
gap ← (≠ seed) + (2÷˜⊢×1+⊢) n2
prefixn ← ( ⌈ 1 + √ 2 × 1 + (2 × n2) - ≠ seed)
suffix ← ⌽ (n2 + 1) ↑ (n2 - prefixn) ↓ seed Extend´ ⌽(1 + ↕prefixn)
result2 ← length ↑ (start + (10 ⋆ 14) - gap + 1) ↓ suffix

•Out "Part 2:"
•Out result2
