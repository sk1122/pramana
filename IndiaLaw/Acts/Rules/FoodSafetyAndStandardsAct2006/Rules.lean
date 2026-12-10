import IndiaLaw.Acts.Rules.FoodSafetyAndStandardsAct2006.Rules.R1
import IndiaLaw.Acts.Rules.FoodSafetyAndStandardsAct2006.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.FoodSafetyAndStandardsAct2006

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 479 := by decide +kernel

theorem count_power : count all .power = 81 := by decide +kernel
theorem count_duty : count all .duty = 262 := by decide +kernel
theorem count_prohibition : count all .prohibition = 37 := by decide +kernel
theorem count_right : count all .right = 5 := by decide +kernel
theorem count_definition : count all .definition = 68 := by decide +kernel
theorem count_establishes : count all .establishes = 7 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 19 := by decide +kernel

theorem powers_court : powersOf all .court = 10 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 7 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 7 := by decide +kernel
theorem powers_person : powersOf all .person = 5 := by decide +kernel
theorem powers_magistrate : powersOf all .magistrate = 1 := by decide +kernel
theorem powers_publicProsecutor : powersOf all .publicProsecutor = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 29 := by decide +kernel

end IndiaLaw.Acts.Rules.FoodSafetyAndStandardsAct2006
