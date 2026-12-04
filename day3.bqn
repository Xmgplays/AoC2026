filename ← {0 < ≠ •args? ⊑ •args; "day3.data"}
data ← '#' = > •FLines filename

Shift ← {((0≤𝕨) ⊑ »‿«)⍟(|𝕨) 𝕩}
Squares ← {+´ ⥊ (⊢∧𝕨⊸Shift˘∧𝕨⊸Shift˘⟜(𝕨⊸Shift)∧𝕨⊸Shift) 𝕩}
result1 ← +´ (1↓↕≠data) Squares¨ < data

•Out "Part 1: "
•Show result1

Part2 ← {⟨h, r⟩ 𝕊 𝕩:
  topright ← h Shift r Shift˘ data
  bottomright ← (r + h) Shift (r - h) Shift˘ data
  bottomleft ← r Shift (- h) Shift˘ data
  +´ ⥊ data ∧ topright ∧ bottomright ∧ bottomleft
}
#Edges ← (¯1↓(∧˝⊏∾¯1⊸⊏˘∾(⌽¯1⊸⊏)≍⌽∘(⊏˘))) 
#Squares2 ← {+´ ⥊ Edges˘ ∾˝ 𝕨‿𝕨↕ 𝕩}
#result2 ← +´ (1↓1+↕≠data) Squares2¨ < data

result2 ← +´ ⥊ (1 ↓˘ ↕ 2 ⥊ ≠ data) Part2¨ < data

•Out "Part 2: "
•Show result2

