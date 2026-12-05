filename ← {0 < ≠ •args? ⊑ •args; "day5.data"}

_ToBase ← {𝕩=0?↕0;(𝕊⌊𝕩÷𝕗)∾𝕗|𝕩}
_Replace ← {𝔽¨⌾((𝕨=𝕩)⊸/)𝕩}
_FromBase ← {𝕗⊸×⊸+˜´⌽ 0 ∾ 𝕩}

_Plain ← {𝕗+10×𝕩}
_Mul ← {𝕗×𝕩}
_Div ← {⌊𝕩÷𝕗}
_ReplaceDigit_ ← {𝕩 = 0? 𝕘 ;10 _FromBase 𝕗 𝔾_Replace 10 _ToBase 𝕩}
Oct ← {10 _FromBase 8 _ToBase 𝕩}
Bksp ← 10 _Div

Parse ← {
  𝕊 ⟨ a, '-', '>', b⟩: (a - '0') _ReplaceDigit_ (b - '0');
  𝕊 "oct": Oct;
  𝕊 "bksp": Bksp ;
  𝕊 𝕩:
    '/' = ⊑ 𝕩? (10 _FromBase 1 ↓ 𝕩 - '0')_Div;
    '*' = ⊑ 𝕩? (10 _FromBase 1 ↓ 𝕩 - '0')_Mul;
    (10 _FromBase 𝕩 - '0')_Plain
}

data ← Parse¨ (¬∘∊⟜"[] "/⊢)¨ 1 ↓ (+`∘=⟜'['⊔⊢) ⊑ •FLines filename

result1 ← +´ ⍷ ⥊ data {𝕎∘𝕏 0}⌜ data {𝕎∘𝕏}⌜ data

•Out "Part 1: "
•Show result1

Condition ← {0≠≠⊑𝕩}
Evolution ← {((∾ 𝕩) ((<⟜10000∧¬∘∊)/⊣)˜ ⍷ ⥊ 𝕨 {𝕎 𝕩}⌜ ⊑ 𝕩)⋈(⍷ ∾ 𝕩)}

result2 ← +´ ¯1 ⊑ data Evolution •_while_ Condition ⟨0⟩‿⟨⟩

•Out "Part 2: "
•Show result2
