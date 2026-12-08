filename ← {0 < ≠ •args? ⊑ •args; "day8.data"}

_FromBase ← {𝕗⊸×⊸+˜´⌽ 0 ∾ 𝕩}

data ← 6‿16‿17 ↓¨ •FLines filename
seed ← ⊑ data
start ← 1 -˜ 10 _FromBase '0' -˜ 1 ⊑ data
length ← 10 _FromBase '0' -˜ 2 ⊑ data

_Naive ← {
    Extend ← {𝕩 ∾ ⌽ 𝕨 ↑ (𝕨 - 1) ↓ 𝕩}
    n ← ⌈ 1 + √ 2 × 𝕩 + 𝕨 - ≠ 𝕗
    𝕨 ↑ 𝕩 ↓ 𝕗 Extend´ ⌽ (1 + ↕n)
}

result1 ← length seed _Naive start

•Out "Part 1:"
•Out result1

GetAnchor ← {0 ⌈ ⌊ 0.5 -˜ 2 ÷˜ √ 1 + 8 × 𝕩 - 𝕨}
LengthAfterN ← {𝕨 + 2 ÷˜ 𝕩 × 𝕩 + 1}
_Proper ← {
  𝕨 𝕗 _𝕣 𝕩:
    𝕩 < ≠ 𝕗 ? 𝕨 𝕗 _Naive 𝕩 ;
    i‿j ← (≠ 𝕗) GetAnchor¨ 𝕩‿(𝕩 + 𝕨)
    recur ← (i + 1 + 2 × j - i) 𝕗 _𝕣 0 ⌈ i
    𝕨 ↑ (𝕩 - (≠ 𝕗) LengthAfterN i) ↓ ∾ (↕ (1 + j - i)) {⌽ (1 + i + 𝕨) ↑ 𝕨 ↓ 𝕩}¨ < recur
}
result2 ← length seed _Proper (10 ⋆ 14) + start

•Out "Part 2:"
•Out result2
