import IndiaLaw.Acts.Rules.ApprenticesAct1961.Rules.R1

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.ApprenticesAct1961

def all : List Rule := rulesR1

theorem rule_phrases : all.length = 241 := by decide +kernel

theorem count_power : count all .power = 30 := by decide +kernel
theorem count_duty : count all .duty = 153 := by decide +kernel
theorem count_prohibition : count all .prohibition = 11 := by decide +kernel
theorem count_right : count all .right = 1 := by decide +kernel
theorem count_definition : count all .definition = 40 := by decide +kernel
theorem count_establishes : count all .establishes = 3 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 3 := by decide +kernel

theorem powers_state : powersOf all .state = 6 := by decide +kernel
theorem powers_government : powersOf all .government = 5 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 4 := by decide +kernel
theorem powers_person : powersOf all .person = 2 := by decide +kernel
theorem powers_whoever : powersOf all .whoever = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 20 := by decide +kernel

end IndiaLaw.Acts.Rules.ApprenticesAct1961
