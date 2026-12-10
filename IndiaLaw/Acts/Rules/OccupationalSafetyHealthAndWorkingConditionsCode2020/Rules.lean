import IndiaLaw.Acts.Rules.OccupationalSafetyHealthAndWorkingConditionsCode2020.Rules.R1
import IndiaLaw.Acts.Rules.OccupationalSafetyHealthAndWorkingConditionsCode2020.Rules.R2
import IndiaLaw.Acts.Rules.OccupationalSafetyHealthAndWorkingConditionsCode2020.Rules.R3

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.OccupationalSafetyHealthAndWorkingConditionsCode2020

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3

theorem rule_phrases : all.length = 701 := by decide +kernel

theorem count_power : count all .power = 151 := by decide +kernel
theorem count_duty : count all .duty = 329 := by decide +kernel
theorem count_prohibition : count all .prohibition = 59 := by decide +kernel
theorem count_right : count all .right = 18 := by decide +kernel
theorem count_definition : count all .definition = 108 := by decide +kernel
theorem count_establishes : count all .establishes = 7 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 29 := by decide +kernel

theorem powers_government : powersOf all .government = 38 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 27 := by decide +kernel
theorem powers_person : powersOf all .person = 16 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 11 := by decide +kernel
theorem powers_court : powersOf all .court = 2 := by decide +kernel
theorem powers_state : powersOf all .state = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 48 := by decide +kernel

end IndiaLaw.Acts.Rules.OccupationalSafetyHealthAndWorkingConditionsCode2020
