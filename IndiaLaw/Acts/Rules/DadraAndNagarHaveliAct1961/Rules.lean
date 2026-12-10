import IndiaLaw.Acts.Rules.DadraAndNagarHaveliAct1961.Rules.R1

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.DadraAndNagarHaveliAct1961

def all : List Rule := rulesR1

theorem rule_phrases : all.length = 31 := by decide +kernel

theorem count_power : count all .power = 8 := by decide +kernel
theorem count_duty : count all .duty = 15 := by decide +kernel
theorem count_prohibition : count all .prohibition = 1 := by decide +kernel
theorem count_right : count all .right = 1 := by decide +kernel
theorem count_definition : count all .definition = 5 := by decide +kernel
theorem count_establishes : count all .establishes = 1 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 0 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 3 := by decide +kernel
theorem powers_court : powersOf all .court = 1 := by decide +kernel
theorem powers_panchayat : powersOf all .panchayat = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 6 := by decide +kernel

end IndiaLaw.Acts.Rules.DadraAndNagarHaveliAct1961
