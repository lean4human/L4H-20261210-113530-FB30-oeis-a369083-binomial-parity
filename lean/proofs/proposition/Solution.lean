-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Parity.ReflectedQuadraticQuarterParity

open D5.S1.Recurrence.Parity.ReflectedQuadraticQuarterParity
  (generatingSeries generating_equation generating_unique hanna_conjecture)

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨⟨generatingSeries, generating_equation⟩, ?_⟩
  intro A hA n
  unfold HannaA369083.IsGF at hA
  rw [generating_unique A hA.1 hA.2]
  simpa only [generatingSeries, PowerSeries.coeff_mk] using hanna_conjecture n
