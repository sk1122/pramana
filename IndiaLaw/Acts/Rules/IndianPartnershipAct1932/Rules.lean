import IndiaLaw.Acts.Rules.IndianPartnershipAct1932.Rules.R1
import IndiaLaw.Acts.Rules.IndianPartnershipAct1932.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.IndianPartnershipAct1932

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 266 := by decide +kernel

theorem count_power : count all .power = 60 := by decide +kernel
theorem count_duty : count all .duty = 162 := by decide +kernel
theorem count_prohibition : count all .prohibition = 23 := by decide +kernel
theorem count_right : count all .right = 10 := by decide +kernel
theorem count_definition : count all .definition = 8 := by decide +kernel
theorem count_establishes : count all .establishes = 0 := by decide +kernel
theorem count_saving : count all .saving = 1 := by decide +kernel
theorem count_penalty : count all .penalty = 2 := by decide +kernel

theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 7 := by decide +kernel
theorem powers_person : powersOf all .person = 6 := by decide +kernel
theorem powers_court : powersOf all .court = 2 := by decide +kernel
theorem powers_state : powersOf all .state = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 5 := by decide +kernel

end IndiaLaw.Acts.Rules.IndianPartnershipAct1932
