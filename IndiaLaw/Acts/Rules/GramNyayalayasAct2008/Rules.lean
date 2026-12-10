import IndiaLaw.Acts.Rules.GramNyayalayasAct2008.Rules.R1

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.GramNyayalayasAct2008

def all : List Rule := rulesR1

theorem rule_phrases : all.length = 162 := by decide +kernel

theorem count_power : count all .power = 28 := by decide +kernel
theorem count_duty : count all .duty = 108 := by decide +kernel
theorem count_prohibition : count all .prohibition = 7 := by decide +kernel
theorem count_right : count all .right = 2 := by decide +kernel
theorem count_definition : count all .definition = 17 := by decide +kernel
theorem count_establishes : count all .establishes = 0 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 0 := by decide +kernel

theorem powers_highCourt : powersOf all .highCourt = 4 := by decide +kernel
theorem powers_court : powersOf all .court = 3 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 2 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 2 := by decide +kernel
theorem powers_accused : powersOf all .accused = 2 := by decide +kernel
theorem powers_complainant : powersOf all .complainant = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 23 := by decide +kernel

end IndiaLaw.Acts.Rules.GramNyayalayasAct2008
