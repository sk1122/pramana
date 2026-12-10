import IndiaLaw.Acts.Rules.SustainableHarnessingAndAdvancementOfNuclearForTransformingIndiaAct2025.Rules.R1
import IndiaLaw.Acts.Rules.SustainableHarnessingAndAdvancementOfNuclearForTransformingIndiaAct2025.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.SustainableHarnessingAndAdvancementOfNuclearForTransformingIndiaAct2025

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 397 := by decide +kernel

theorem count_power : count all .power = 98 := by decide +kernel
theorem count_duty : count all .duty = 177 := by decide +kernel
theorem count_prohibition : count all .prohibition = 31 := by decide +kernel
theorem count_right : count all .right = 8 := by decide +kernel
theorem count_definition : count all .definition = 67 := by decide +kernel
theorem count_establishes : count all .establishes = 6 := by decide +kernel
theorem count_saving : count all .saving = 3 := by decide +kernel
theorem count_penalty : count all .penalty = 7 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 46 := by decide +kernel
theorem powers_person : powersOf all .person = 9 := by decide +kernel
theorem powers_commission : powersOf all .commission = 7 := by decide +kernel
theorem powers_government : powersOf all .government = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 50 := by decide +kernel

end IndiaLaw.Acts.Rules.SustainableHarnessingAndAdvancementOfNuclearForTransformingIndiaAct2025
