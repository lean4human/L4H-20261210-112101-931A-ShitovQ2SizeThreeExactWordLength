import Mathlib

/-- The complex span of the ordered products of exactly `k` matrices from `S`. -/
def shitovSizeThreeExactWordSpan (S : Set (Matrix (Fin 3) (Fin 3) ℂ)) (k : ℕ) :
    Submodule ℂ (Matrix (Fin 3) (Fin 3) ℂ) :=
  Submodule.span ℂ (Set.range fun f : Fin k → S =>
    (List.ofFn fun i => (f i : Matrix (Fin 3) (Fin 3) ℂ)).prod)

/-- Shitov's Question 2 in size three, with both universality and sharpness. -/
def wishpool_target_prop : Prop :=
  IsLeast {k : ℕ | 0 < k ∧ ∀ S : Set (Matrix (Fin 3) (Fin 3) ℂ),
    (∃ m : ℕ, 0 < m ∧ shitovSizeThreeExactWordSpan S m = ⊤) →
      shitovSizeThreeExactWordSpan S k = ⊤} 7
