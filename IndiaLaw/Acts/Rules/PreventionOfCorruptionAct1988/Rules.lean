import IndiaLaw.Acts.Rules.PreventionOfCorruptionAct1988.Rules.R1

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.PreventionOfCorruptionAct1988

def all : List Rule := rulesR1

theorem rule_phrases : all.length = 180 := by decide +kernel

theorem count_power : count all .power = 24 := by decide +kernel
theorem count_duty : count all .duty = 87 := by decide +kernel
theorem count_prohibition : count all .prohibition = 25 := by decide +kernel
theorem count_right : count all .right = 1 := by decide +kernel
theorem count_definition : count all .definition = 21 := by decide +kernel
theorem count_establishes : count all .establishes = 2 := by decide +kernel
theorem count_saving : count all .saving = 1 := by decide +kernel
theorem count_penalty : count all .penalty = 19 := by decide +kernel

theorem powers_judge : powersOf all .judge = 6 := by decide +kernel
theorem powers_court : powersOf all .court = 3 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 2 := by decide +kernel
theorem powers_person : powersOf all .person = 2 := by decide +kernel
theorem powers_unionTerritory : powersOf all .unionTerritory = 1 := by decide +kernel
theorem powers_union : powersOf all .union = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 31 := by decide +kernel

end IndiaLaw.Acts.Rules.PreventionOfCorruptionAct1988
