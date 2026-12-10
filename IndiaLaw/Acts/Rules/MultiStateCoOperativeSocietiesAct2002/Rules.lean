import IndiaLaw.Acts.Rules.MultiStateCoOperativeSocietiesAct2002.Rules.R1
import IndiaLaw.Acts.Rules.MultiStateCoOperativeSocietiesAct2002.Rules.R2
import IndiaLaw.Acts.Rules.MultiStateCoOperativeSocietiesAct2002.Rules.R3

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.MultiStateCoOperativeSocietiesAct2002

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3

theorem rule_phrases : all.length = 661 := by decide +kernel

theorem count_power : count all .power = 139 := by decide +kernel
theorem count_duty : count all .duty = 371 := by decide +kernel
theorem count_prohibition : count all .prohibition = 67 := by decide +kernel
theorem count_right : count all .right = 11 := by decide +kernel
theorem count_definition : count all .definition = 61 := by decide +kernel
theorem count_establishes : count all .establishes = 6 := by decide +kernel
theorem count_saving : count all .saving = 1 := by decide +kernel
theorem count_penalty : count all .penalty = 5 := by decide +kernel

theorem powers_state : powersOf all .state = 46 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 20 := by decide +kernel
theorem powers_person : powersOf all .person = 7 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 2 := by decide +kernel
theorem powers_court : powersOf all .court = 1 := by decide +kernel
theorem powers_government : powersOf all .government = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 65 := by decide +kernel

end IndiaLaw.Acts.Rules.MultiStateCoOperativeSocietiesAct2002
