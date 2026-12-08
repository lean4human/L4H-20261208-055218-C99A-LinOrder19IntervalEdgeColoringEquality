import Mathlib

/-- A positive span is attainable on a simple graph with exactly 19 labeled vertices.
An increasing endpoint pair records each undirected edge exactly once. -/
def lin19Attainable (w : ℕ) : Prop :=
  0 < w ∧
    ∃ (edges : Finset (Fin 19 × Fin 19)) (color : Fin 19 × Fin 19 → ℕ)
      (first stop : Fin 19 → ℕ),
      (∀ e ∈ edges, e.1 < e.2) ∧
      (∀ e ∈ edges, 1 ≤ color e ∧ color e ≤ w) ∧
      (∀ e ∈ edges, ∀ f ∈ edges, ∀ v : Fin 19,
        (v = e.1 ∨ v = e.2) → (v = f.1 ∨ v = f.2) →
        color e = color f → e = f) ∧
      (∀ t : ℕ, 1 ≤ t → t ≤ w → ∃ e ∈ edges, color e = t) ∧
      (∀ v : Fin 19, ∀ t : ℕ,
        (∃ e ∈ edges, color e = t ∧ (v = e.1 ∨ v = e.2)) ↔
          first v ≤ t ∧ t < stop v)

/-- Lin's Takagi bound at n = 19, evaluated via Lemma 3.6 with q = 5. -/
def lin19WStar : ℕ :=
  2 * 19 - 2 - (5 + if 3 * 2 ^ (5 - 2) < 19 ∧ 19 < 2 ^ 5 then 1 else 0)

/-- M(19) = W*(19): the paper's bound is the greatest attainable positive span. -/
def wishpool_target_prop : Prop :=
  IsGreatest {w : ℕ | lin19Attainable w} lin19WStar
