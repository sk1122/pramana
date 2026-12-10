import IndiaLaw.Acts.Rules.RightToInformationAct2005.Rules.R1

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.RightToInformationAct2005

def all : List Rule := rulesR1

theorem rule_phrases : all.length = 188 := by decide +kernel

theorem count_power : count all .power = 34 := by decide +kernel
theorem count_duty : count all .duty = 109 := by decide +kernel
theorem count_prohibition : count all .prohibition = 17 := by decide +kernel
theorem count_right : count all .right = 7 := by decide +kernel
theorem count_definition : count all .definition = 18 := by decide +kernel
theorem count_establishes : count all .establishes = 3 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 0 := by decide +kernel

theorem powers_state : powersOf all .state = 6 := by decide +kernel
theorem powers_commission : powersOf all .commission = 5 := by decide +kernel
theorem powers_president : powersOf all .president = 2 := by decide +kernel
theorem powers_governor : powersOf all .governor = 2 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 2 := by decide +kernel
theorem powers_government : powersOf all .government = 2 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 42 := by decide +kernel

end IndiaLaw.Acts.Rules.RightToInformationAct2005
