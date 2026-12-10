import IndiaLaw.Acts.Rules.CompensatoryAfforestationFundAct2016.Rules.R1

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.CompensatoryAfforestationFundAct2016

def all : List Rule := rulesR1

theorem rule_phrases : all.length = 156 := by decide +kernel

theorem count_power : count all .power = 22 := by decide +kernel
theorem count_duty : count all .duty = 92 := by decide +kernel
theorem count_prohibition : count all .prohibition = 2 := by decide +kernel
theorem count_right : count all .right = 2 := by decide +kernel
theorem count_definition : count all .definition = 25 := by decide +kernel
theorem count_establishes : count all .establishes = 13 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 0 := by decide +kernel

theorem powers_state : powersOf all .state = 7 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 4 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 3 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 28 := by decide +kernel

end IndiaLaw.Acts.Rules.CompensatoryAfforestationFundAct2016
