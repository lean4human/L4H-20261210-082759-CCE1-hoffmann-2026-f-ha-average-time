-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.StatisticalMechanics.CellularAutomata.HoffmannAverageTimeRefutation

open scoped BigOperators

namespace D5.S3.StatisticalMechanics.CellularAutomata.HoffmannAverageTimeRefutation

private theorem target_survival_eq {n : ℕ} [NeZero n] (ha : Bool) (t : ℕ)
    (x : Fin n → Bool) : hoffmannSurvival ha t x = survival ha t x := by
  induction t generalizing x with
  | zero => rfl
  | succ t ih =>
    change (∑ i : Fin n, hoffmannSurvival ha t (hoffmannStep ha x i)) / (n : ℚ) =
      (∑ i : Fin n, survival ha t (step ha x i)) / (n : ℚ)
    have step_eq : hoffmannStep ha x = step ha x := rfl
    simp only [step_eq, ih]

private theorem target_classificationTime_eq (n : ℕ) [NeZero n] (ha : Bool) :
    hoffmannClassificationTime n ha = classificationTime n ha := by
  simp only [hoffmannClassificationTime, classificationTime, target_survival_eq]

end D5.S3.StatisticalMechanics.CellularAutomata.HoffmannAverageTimeRefutation

open D5.S3.StatisticalMechanics.CellularAutomata.HoffmannAverageTimeRefutation in
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  unfold wishpool_target_prop at h
  apply result
  unfold claim
  intro n _ hn
  simpa only [target_classificationTime_eq] using h n hn
