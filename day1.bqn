filename ← {0 < ≠ •args? ⊑ •args; "day1.data"}
data ← •Flines filename

Parse ← +⟜(10⊸×)´∘⌽¨ -⟜'0'

result1 ← ×´ (⍷⊏˜(3↑⍒)∘(≠¨⊐⊸⊔)) Parse data

•Out "Part 1: "
•Show result1

result2 ← ×´ (⍷⊏˜(3↑⍋)∘(≠¨⊐⊸⊔)) Parse data

•Out "Part 2: "
•Show result2

