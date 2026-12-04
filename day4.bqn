filename ← {0 < ≠ •args? ⊑ •args; "day4.data"}
Parse ← "?roygbv"⊸⊐ 

data ← Parse¨ •FLines filename

#Pred ← {𝕩=¯1 ? ¯1; (𝕨 = 0) ∨ (𝕩 = 0)? 𝕨+𝕩; 𝕩=𝕨 ? 𝕩; ¯1}
Pred ← (-∘¬∘(=∨=⟜0∨0⊸=)+(+×=⟜0∨0⊸=)+(=×⊢))
Part1 ← { 𝕩 (1⊸+)•_while_{0 > ⌊´ Pred˝ ↑‿𝕩 ⥊ 𝕨} 1}

#start1 ← •MonoTime @
result1 ← +´ Part1¨ data
#end1 ← •MonoTime @

#result1 ← +´ 1 + (⊑ 1 ⊐˜ Part1)¨ data
•Out "Part 1: "# ∾ •Fmt end1 - start1
•Show result1

#start2 ← •MonoTime @
result2 ← Part1 ∾ data
#end2 ← •MonoTime @

#result2 ← 1 + ⊑ 1 ⊐˜ Part1 ∾ data
•Out "Part 2: " #∾ •Fmt end2 - start2
•Show result2

