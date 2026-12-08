import Mathlib.Data.Multiset.Interval

/-- Two copies of each positive integer below `n`, and one copy of `n`. -/
def chuSchreierItem4Ground (n : ℕ) : Multiset ℕ :=
  ((Finset.Icc 1 (n - 1)).val.bind fun i => Multiset.replicate 2 i) + {n}

/-- The count at a positive index. Taking `toFinset` counts each submultiset once. -/
def chuSchreierItem4Count (n : ℕ) : ℕ :=
  ((chuSchreierItem4Ground n).powerset.toFinset.filter fun F =>
    ∃ h : n ∈ F, 1 * F.card ≤ 5 * F.toFinset.min' ⟨n, Multiset.mem_toFinset.2 h⟩).card

def wishpool_target_prop : Prop :=
  ([1, 2, 3, 4, 5, 6, 7].map chuSchreierItem4Count = [1, 3, 9, 23, 54, 127, 314]) ∧
    ∀ n : ℕ, 8 ≤ n →
      let a (m : ℕ) := (chuSchreierItem4Count m : ℤ)
      a n = 5 * a (n - 1) - 10 * a (n - 2) + 10 * a (n - 3) - 4 * a (n - 5) +
        a (n - 6) + a (n - 7)
