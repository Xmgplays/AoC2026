Parse ← "roygbv"⊸⊐ 
filename ← {0 < ≠ •args? ⊑ •args; "day2.data"}
data ← Parse ⊑ •FLines filename

Part1 ← {+´ {6¨⌾((𝕩=0)⊸/)𝕩} 6 | -⟜» 𝕩}
result1 ← Part1 data

•Out "Part 1: "
•Show result1

result2 ← Part1 {(⍒ 6⊸| -⟜1 𝕩)⊏𝕩} data
# repeats ← +´ 6 × 1 -˜ ≠¨ ⊐⊸⊔ data
# betweens ← +´ {6¨⌾((𝕩=0)⊸/)𝕩} 6 | -⟜» {(⍒ 6⊸| -⟜1 𝕩)⊏𝕩} ⍷ data
# result2 ← repeats + betweens

•Out "Part 2: "
•Show result2

