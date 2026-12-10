import IndiaLaw.Acts.Rules.CentralExciseAct1944.Rules.R1
import IndiaLaw.Acts.Rules.CentralExciseAct1944.Rules.R2
import IndiaLaw.Acts.Rules.CentralExciseAct1944.Rules.R3

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.CentralExciseAct1944

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3

theorem rule_phrases : all.length = 661 := by decide +kernel

theorem count_power : count all .power = 138 := by decide +kernel
theorem count_duty : count all .duty = 346 := by decide +kernel
theorem count_prohibition : count all .prohibition = 49 := by decide +kernel
theorem count_right : count all .right = 7 := by decide +kernel
theorem count_definition : count all .definition = 100 := by decide +kernel
theorem count_establishes : count all .establishes = 10 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 11 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 22 := by decide +kernel
theorem powers_person : powersOf all .person = 14 := by decide +kernel
theorem powers_commission : powersOf all .commission = 9 := by decide +kernel
theorem powers_chairman : powersOf all .chairman = 4 := by decide +kernel
theorem powers_court : powersOf all .court = 1 := by decide +kernel
theorem powers_president : powersOf all .president = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 45 := by decide +kernel

end IndiaLaw.Acts.Rules.CentralExciseAct1944
