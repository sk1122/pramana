import IndiaLaw.Acts.Rules.LifeInsuranceCorporationAct1956.Rules.R1
import IndiaLaw.Acts.Rules.LifeInsuranceCorporationAct1956.Rules.R2
import IndiaLaw.Acts.Rules.LifeInsuranceCorporationAct1956.Rules.R3

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.LifeInsuranceCorporationAct1956

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3

theorem rule_phrases : all.length = 567 := by decide +kernel

theorem count_power : count all .power = 87 := by decide +kernel
theorem count_duty : count all .duty = 336 := by decide +kernel
theorem count_prohibition : count all .prohibition = 37 := by decide +kernel
theorem count_right : count all .right = 14 := by decide +kernel
theorem count_definition : count all .definition = 72 := by decide +kernel
theorem count_establishes : count all .establishes = 17 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 4 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 17 := by decide +kernel
theorem powers_person : powersOf all .person = 6 := by decide +kernel
theorem powers_governmentOfIndia : powersOf all .governmentOfIndia = 1 := by decide +kernel
theorem powers_chairman : powersOf all .chairman = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 10 := by decide +kernel

end IndiaLaw.Acts.Rules.LifeInsuranceCorporationAct1956
