import IndiaLaw.Acts.Rules.CopyrightAct1957.Rules.R1
import IndiaLaw.Acts.Rules.CopyrightAct1957.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.CopyrightAct1957

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 450 := by decide +kernel

theorem count_power : count all .power = 83 := by decide +kernel
theorem count_duty : count all .duty = 195 := by decide +kernel
theorem count_prohibition : count all .prohibition = 67 := by decide +kernel
theorem count_right : count all .right = 20 := by decide +kernel
theorem count_definition : count all .definition = 65 := by decide +kernel
theorem count_establishes : count all .establishes = 5 := by decide +kernel
theorem count_saving : count all .saving = 2 := by decide +kernel
theorem count_penalty : count all .penalty = 13 := by decide +kernel

theorem powers_person : powersOf all .person = 16 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 12 := by decide +kernel
theorem powers_court : powersOf all .court = 6 := by decide +kernel
theorem powers_state : powersOf all .state = 1 := by decide +kernel
theorem powers_chairman : powersOf all .chairman = 1 := by decide +kernel
theorem powers_policeOfficer : powersOf all .policeOfficer = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 6 := by decide +kernel

end IndiaLaw.Acts.Rules.CopyrightAct1957
