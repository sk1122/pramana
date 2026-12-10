import IndiaLaw.Acts.Rules.BiharAndWestBengalTransferOfTerritoriesAct1956.Rules.R1

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.BiharAndWestBengalTransferOfTerritoriesAct1956

def all : List Rule := rulesR1

theorem rule_phrases : all.length = 154 := by decide +kernel

theorem count_power : count all .power = 12 := by decide +kernel
theorem count_duty : count all .duty = 97 := by decide +kernel
theorem count_prohibition : count all .prohibition = 7 := by decide +kernel
theorem count_right : count all .right = 3 := by decide +kernel
theorem count_definition : count all .definition = 29 := by decide +kernel
theorem count_establishes : count all .establishes = 3 := by decide +kernel
theorem count_saving : count all .saving = 1 := by decide +kernel
theorem count_penalty : count all .penalty = 2 := by decide +kernel

theorem powers_president : powersOf all .president = 2 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 2 := by decide +kernel
theorem powers_government : powersOf all .government = 2 := by decide +kernel
theorem powers_councilOfStates : powersOf all .councilOfStates = 1 := by decide +kernel
theorem powers_governor : powersOf all .governor = 1 := by decide +kernel
theorem powers_court : powersOf all .court = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 23 := by decide +kernel

end IndiaLaw.Acts.Rules.BiharAndWestBengalTransferOfTerritoriesAct1956
