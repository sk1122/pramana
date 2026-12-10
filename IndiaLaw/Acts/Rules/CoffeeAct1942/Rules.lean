import IndiaLaw.Acts.Rules.CoffeeAct1942.Rules.R1

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.CoffeeAct1942

def all : List Rule := rulesR1

theorem rule_phrases : all.length = 157 := by decide +kernel

theorem count_power : count all .power = 36 := by decide +kernel
theorem count_duty : count all .duty = 75 := by decide +kernel
theorem count_prohibition : count all .prohibition = 14 := by decide +kernel
theorem count_right : count all .right = 4 := by decide +kernel
theorem count_definition : count all .definition = 18 := by decide +kernel
theorem count_establishes : count all .establishes = 1 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 9 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 4 := by decide +kernel
theorem powers_chairman : powersOf all .chairman = 2 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 1 := by decide +kernel
theorem powers_unionTerritory : powersOf all .unionTerritory = 1 := by decide +kernel
theorem powers_person : powersOf all .person = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 4 := by decide +kernel

end IndiaLaw.Acts.Rules.CoffeeAct1942
