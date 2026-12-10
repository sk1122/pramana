import IndiaLaw.Acts.Rules.NorthernIndiaCanalAndDrainageAct1873.Rules.R1
import IndiaLaw.Acts.Rules.NorthernIndiaCanalAndDrainageAct1873.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.NorthernIndiaCanalAndDrainageAct1873

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 296 := by decide +kernel

theorem count_power : count all .power = 89 := by decide +kernel
theorem count_duty : count all .duty = 165 := by decide +kernel
theorem count_prohibition : count all .prohibition = 13 := by decide +kernel
theorem count_right : count all .right = 8 := by decide +kernel
theorem count_definition : count all .definition = 16 := by decide +kernel
theorem count_establishes : count all .establishes = 2 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 3 := by decide +kernel

theorem powers_person : powersOf all .person = 18 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 13 := by decide +kernel
theorem powers_government : powersOf all .government = 1 := by decide +kernel
theorem powers_magistrate : powersOf all .magistrate = 1 := by decide +kernel
theorem powers_legislature : powersOf all .legislature = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 8 := by decide +kernel

end IndiaLaw.Acts.Rules.NorthernIndiaCanalAndDrainageAct1873
