import IndiaLaw.Acts.Rules.NationalMedicalCommissionAct2019.Rules.R1
import IndiaLaw.Acts.Rules.NationalMedicalCommissionAct2019.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.NationalMedicalCommissionAct2019

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 307 := by decide +kernel

theorem count_power : count all .power = 55 := by decide +kernel
theorem count_duty : count all .duty = 183 := by decide +kernel
theorem count_prohibition : count all .prohibition = 15 := by decide +kernel
theorem count_right : count all .right = 7 := by decide +kernel
theorem count_definition : count all .definition = 38 := by decide +kernel
theorem count_establishes : count all .establishes = 8 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 1 := by decide +kernel

theorem powers_commission : powersOf all .commission = 12 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 10 := by decide +kernel
theorem powers_person : powersOf all .person = 4 := by decide +kernel
theorem powers_state : powersOf all .state = 2 := by decide +kernel
theorem powers_unionTerritory : powersOf all .unionTerritory = 1 := by decide +kernel
theorem powers_president : powersOf all .president = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 56 := by decide +kernel

end IndiaLaw.Acts.Rules.NationalMedicalCommissionAct2019
