import IndiaLaw.Acts.Rules.AdvocatesAct1961.Rules.R1
import IndiaLaw.Acts.Rules.AdvocatesAct1961.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.AdvocatesAct1961

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 334 := by decide +kernel

theorem count_power : count all .power = 79 := by decide +kernel
theorem count_duty : count all .duty = 197 := by decide +kernel
theorem count_prohibition : count all .prohibition = 12 := by decide +kernel
theorem count_right : count all .right = 15 := by decide +kernel
theorem count_definition : count all .definition = 15 := by decide +kernel
theorem count_establishes : count all .establishes = 11 := by decide +kernel
theorem count_saving : count all .saving = 3 := by decide +kernel
theorem count_penalty : count all .penalty = 2 := by decide +kernel

theorem powers_state : powersOf all .state = 18 := by decide +kernel
theorem powers_person : powersOf all .person = 7 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 4 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 4 := by decide +kernel
theorem powers_advocateGeneral : powersOf all .advocateGeneral = 2 := by decide +kernel
theorem powers_supremeCourt : powersOf all .supremeCourt = 2 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 71 := by decide +kernel

end IndiaLaw.Acts.Rules.AdvocatesAct1961
