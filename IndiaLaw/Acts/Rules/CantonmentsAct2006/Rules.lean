import IndiaLaw.Acts.Rules.CantonmentsAct2006.Rules.R1
import IndiaLaw.Acts.Rules.CantonmentsAct2006.Rules.R2
import IndiaLaw.Acts.Rules.CantonmentsAct2006.Rules.R3
import IndiaLaw.Acts.Rules.CantonmentsAct2006.Rules.R4
import IndiaLaw.Acts.Rules.CantonmentsAct2006.Rules.R5

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.CantonmentsAct2006

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3 ++ rulesR4 ++ rulesR5

theorem rule_phrases : all.length = 1246 := by decide +kernel

theorem count_power : count all .power = 348 := by decide +kernel
theorem count_duty : count all .duty = 591 := by decide +kernel
theorem count_prohibition : count all .prohibition = 112 := by decide +kernel
theorem count_right : count all .right = 15 := by decide +kernel
theorem count_definition : count all .definition = 113 := by decide +kernel
theorem count_establishes : count all .establishes = 14 := by decide +kernel
theorem count_saving : count all .saving = 5 := by decide +kernel
theorem count_penalty : count all .penalty = 48 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 39 := by decide +kernel
theorem powers_person : powersOf all .person = 35 := by decide +kernel
theorem powers_president : powersOf all .president = 5 := by decide +kernel
theorem powers_vicePresident : powersOf all .vicePresident = 3 := by decide +kernel
theorem powers_districtMagistrate : powersOf all .districtMagistrate = 3 := by decide +kernel
theorem powers_court : powersOf all .court = 3 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 57 := by decide +kernel

end IndiaLaw.Acts.Rules.CantonmentsAct2006
