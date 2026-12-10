import IndiaLaw.Acts.Rules.NationalCommissionForAlliedAndHealthcareProfessionsAct2021.Rules.R1
import IndiaLaw.Acts.Rules.NationalCommissionForAlliedAndHealthcareProfessionsAct2021.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.NationalCommissionForAlliedAndHealthcareProfessionsAct2021

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 274 := by decide +kernel

theorem count_power : count all .power = 45 := by decide +kernel
theorem count_duty : count all .duty = 155 := by decide +kernel
theorem count_prohibition : count all .prohibition = 20 := by decide +kernel
theorem count_right : count all .right = 5 := by decide +kernel
theorem count_definition : count all .definition = 30 := by decide +kernel
theorem count_establishes : count all .establishes = 15 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 4 := by decide +kernel

theorem powers_commission : powersOf all .commission = 10 := by decide +kernel
theorem powers_state : powersOf all .state = 10 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 8 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 2 := by decide +kernel
theorem powers_person : powersOf all .person = 1 := by decide +kernel
theorem powers_whoever : powersOf all .whoever = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 89 := by decide +kernel

end IndiaLaw.Acts.Rules.NationalCommissionForAlliedAndHealthcareProfessionsAct2021
