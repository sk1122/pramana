import IndiaLaw.Acts.Rules.CodeOnSocialSecurity2020.Rules.R1
import IndiaLaw.Acts.Rules.CodeOnSocialSecurity2020.Rules.R2
import IndiaLaw.Acts.Rules.CodeOnSocialSecurity2020.Rules.R3
import IndiaLaw.Acts.Rules.CodeOnSocialSecurity2020.Rules.R4
import IndiaLaw.Acts.Rules.CodeOnSocialSecurity2020.Rules.R5

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.CodeOnSocialSecurity2020

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3 ++ rulesR4 ++ rulesR5

theorem rule_phrases : all.length = 1125 := by decide +kernel

theorem count_power : count all .power = 247 := by decide +kernel
theorem count_duty : count all .duty = 587 := by decide +kernel
theorem count_prohibition : count all .prohibition = 78 := by decide +kernel
theorem count_right : count all .right = 29 := by decide +kernel
theorem count_definition : count all .definition = 148 := by decide +kernel
theorem count_establishes : count all .establishes = 16 := by decide +kernel
theorem count_saving : count all .saving = 3 := by decide +kernel
theorem count_penalty : count all .penalty = 17 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 43 := by decide +kernel
theorem powers_government : powersOf all .government = 36 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 16 := by decide +kernel
theorem powers_person : powersOf all .person = 13 := by decide +kernel
theorem powers_state : powersOf all .state = 4 := by decide +kernel
theorem powers_court : powersOf all .court = 2 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 89 := by decide +kernel

end IndiaLaw.Acts.Rules.CodeOnSocialSecurity2020
