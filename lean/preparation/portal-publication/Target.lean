import Mathlib

def wishpool_target_prop : Prop :=
  ∀ χ : SimpleGraph.TopEdgeLabeling (Fin 36) (Fin 3),
    ∃ (omitted : Fin 3) (f : (Bool ⊕ (Fin 17 ⊕ Fin 17)) ≃ Fin 36),
      let G : SimpleGraph (Fin 36) := (χ.labelGraph omitted)ᶜ
      G.Adj (f (.inl false)) (f (.inl true)) ∧
        (∀ i : Fin 17, G.Adj (f (.inl false)) (f (.inr (.inl i)))) ∧
        (∀ i : Fin 17, G.Adj (f (.inl true)) (f (.inr (.inr i))))
