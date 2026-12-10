import IndiaLaw.Acts.Rules.InformationTechnologyAct2000.Rules.R1
import IndiaLaw.Acts.Rules.InformationTechnologyAct2000.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.InformationTechnologyAct2000

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 383 := by decide +kernel

theorem count_power : count all .power = 70 := by decide +kernel
theorem count_duty : count all .duty = 180 := by decide +kernel
theorem count_prohibition : count all .prohibition = 19 := by decide +kernel
theorem count_right : count all .right = 0 := by decide +kernel
theorem count_definition : count all .definition = 72 := by decide +kernel
theorem count_establishes : count all .establishes = 3 := by decide +kernel
theorem count_saving : count all .saving = 2 := by decide +kernel
theorem count_penalty : count all .penalty = 37 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 14 := by decide +kernel
theorem powers_government : powersOf all .government = 6 := by decide +kernel
theorem powers_person : powersOf all .person = 5 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 2 := by decide +kernel
theorem powers_state : powersOf all .state = 2 := by decide +kernel
theorem powers_court : powersOf all .court = 2 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 25 := by decide +kernel

end IndiaLaw.Acts.Rules.InformationTechnologyAct2000
