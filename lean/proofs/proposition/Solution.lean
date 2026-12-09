-- trureturing-ref: 28ebd83de70cc263bb273b1f5140cffafc25301c
import Target
import D5.S1.Recurrence.SchreierMultisets.ChuSchreierMultisetProblemTwo

open scoped BigOperators
open D5.S1.Recurrence.SchreierMultisets.ChuSchreierMultisetProblemTwo

private theorem count_as_compositions {n : ℕ} (hn : 0 < n) :
    chuSchreierItem4Count n = ∑ r : Fin 5, c 2 1 5 (by decide) (5 * (n : ℤ) - 1 - r.val) := by
  obtain ⟨_, _, _, _, _, _, hsample, _⟩ := problem2_positive 2 1 5 (by decide) (by decide) (by decide)
  have h := hsample n
  rw [a, ite_eq_right hn.ne'] at h
  exact h

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨?_, ?_⟩
  · simp only [List.map_cons, List.map_nil, count_as_compositions (by decide : 0 < 1),
      count_as_compositions (by decide : 0 < 2), count_as_compositions (by decide : 0 < 3),
      count_as_compositions (by decide : 0 < 4), count_as_compositions (by decide : 0 < 5),
      count_as_compositions (by decide : 0 < 6), count_as_compositions (by decide : 0 < 7)]
    decide +kernel
  · exact item4_positive
