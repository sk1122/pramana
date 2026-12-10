import IndiaLaw.Acts.Rules.IndianVeterinaryCouncilAct1984.Rules.R1
import IndiaLaw.Acts.Rules.IndianVeterinaryCouncilAct1984.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.IndianVeterinaryCouncilAct1984

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 343 := by decide +kernel

theorem count_power : count all .power = 65 := by decide +kernel
theorem count_duty : count all .duty = 228 := by decide +kernel
theorem count_prohibition : count all .prohibition = 16 := by decide +kernel
theorem count_right : count all .right = 5 := by decide +kernel
theorem count_definition : count all .definition = 20 := by decide +kernel
theorem count_establishes : count all .establishes = 4 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 5 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 17 := by decide +kernel
theorem powers_state : powersOf all .state = 12 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 6 := by decide +kernel
theorem powers_person : powersOf all .person = 4 := by decide +kernel
theorem powers_vicePresident : powersOf all .vicePresident = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 63 := by decide +kernel

end IndiaLaw.Acts.Rules.IndianVeterinaryCouncilAct1984
