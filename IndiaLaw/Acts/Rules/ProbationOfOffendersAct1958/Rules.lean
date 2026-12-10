import IndiaLaw.Acts.Rules.ProbationOfOffendersAct1958.Rules.R1

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.ProbationOfOffendersAct1958

def all : List Rule := rulesR1

theorem rule_phrases : all.length = 60 := by decide +kernel

theorem count_power : count all .power = 25 := by decide +kernel
theorem count_duty : count all .duty = 21 := by decide +kernel
theorem count_prohibition : count all .prohibition = 6 := by decide +kernel
theorem count_right : count all .right = 0 := by decide +kernel
theorem count_definition : count all .definition = 7 := by decide +kernel
theorem count_establishes : count all .establishes = 0 := by decide +kernel
theorem count_saving : count all .saving = 1 := by decide +kernel
theorem count_penalty : count all .penalty = 0 := by decide +kernel

theorem powers_court : powersOf all .court = 14 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 1 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 5 := by decide +kernel

end IndiaLaw.Acts.Rules.ProbationOfOffendersAct1958
