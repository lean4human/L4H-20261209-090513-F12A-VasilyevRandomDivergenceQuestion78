-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S1.Dynamics.Recurrence.VasilyevRandomDivergence

theorem wishpool_solution : wishpool_target_prop := by
  intro p _hp0 _hp1 hp
  exact D5.S1.Dynamics.Recurrence.VasilyevRandomDivergence.result p hp
