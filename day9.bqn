filename ← {0 < ≠ •args? ⊑ •args; "day9.data"}
_AsBase ← {𝕗⊸×⊸+˜´⌽ 0 ∾ 𝕩}
_Fixpoint ← {⊑ (𝔽∘⊑⋈⊑) •_while_ (≢´) 𝕩‿@}

Parse ← {> ".|LJ"‿".-FL"‿".|F7"‿".-J7" ∊˜¨ < 𝕩}

data ← Parse > •FLines filename

Possible ← {> (»2⊸⊏)‿(«˘3⊸⊏)‿(«0⊸⊏)‿(»˘1⊸⊏) {𝕎𝕩}¨< 𝕩}
Forced ← {Possible (2 ≥ +˝ 𝕩)⊸∧˘ 𝕩}
Evolve ← {Forced⊸{𝕨 ∨ (2 ≠ +˝ 𝕨)⊸∧˘ 𝕩} (Possible∧⊢) 𝕩}

# Pretty ← (< "###7#-F.#J|.L...") ⊑˜¨ ·2 _AsBase ¨ ∾¨˝

Basecost ← (< 0‿0‿0‿7‿0‿3‿5‿0‿0‿13‿2‿0‿11‿0‿0‿0) ⊑˜¨ ·2 _AsBase ¨ ∾¨˝
PositionFactor ← {1 + +´¨ 1000⊸×⌾(1⊸⊑)¨ ↕𝕩}
TotalCost ← +´+˝∘(PositionFactor∘≢×⊢)∘Basecost

result ← Evolve _Fixpoint data

result1 ← TotalCost result

•Out "Part 1:"
•Show result1

OneLoop ← {(∨˝ 𝕩) ≡ ∨˝ (𝕩×˘≢⥊·∨˝⊢∨Possible)_Fixpoint 𝕩 ×˘ {𝕩 ⥊ 1⌾⊑ (1 ↓ 𝕩) ⥊ 0} ≢ 𝕩}
AbandonBranch ← {(∨´ ⥊ 1 = +˝ Possible 𝕩) ∨ (∨´ ⥊ 2 < +˝ Forced 𝕩) ∨ ¬ OneLoop 𝕩}
all_traces ← ∾¨˝ > ".|LJ"‿".-FL"‿".|F7"‿".-J7" ∊˜¨ < "LFJ7-|"
Valids ← {2 ≥ +´ 𝕩? ⟨⟩ ; 4 = +´ 𝕩 ? all_traces; 𝕩 (¬(∨´¨⊢∧<∘¬∘⊣)/⊢) all_traces }
Next ← {{((2⊸<·+´¯1⊸⊑)¨/⊢) ⥊ (↕≢𝕩) ⋈¨ 𝕩} ∾¨˝∘Possible 𝕩}

Search2 ← {
  i 𝕊 poss‿circ:
    old ← circ
    new ← Evolve _Fixpoint (⊑ poss) {(⊑ 𝕨)⌾(i⊸⊑) 𝕩}˘ circ
    { AbandonBranch new ? (1 ↓ poss)‿circ;
      exploredbranch ← 1 ⊑ Search2 new
        (¬ ∨´ ⥊ 2 < +˝ exploredbranch) ∧ ¬ AbandonBranch exploredbranch ?
        ⟨⟩‿exploredbranch;
      (1 ↓ poss)‿circ
    };
  𝕊 𝕩:
    n ← Next 𝕩
    0 < ≠ n ?
    i‿p ← ⊑ n
    poss ← Valids p
    i 𝕊 •_while_ {i 𝕊 poss‿circ: ¬ (0 = ≠ poss) ∨ (¬ ∨´ ⥊ 2 < +˝ circ) } poss‿𝕩;
  ⟨⟩‿𝕩
}

result2 ← 1 ⊑ Search2 result

•Out "Part 2:"
•Show TotalCost result2
