import IndiaLaw.Acts.Rules.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002.Rules.R1
import IndiaLaw.Acts.Rules.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 330 := by decide +kernel

theorem count_power : count all .power = 77 := by decide +kernel
theorem count_duty : count all .duty = 149 := by decide +kernel
theorem count_prohibition : count all .prohibition = 28 := by decide +kernel
theorem count_right : count all .right = 15 := by decide +kernel
theorem count_definition : count all .definition = 55 := by decide +kernel
theorem count_establishes : count all .establishes = 0 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 6 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 12 := by decide +kernel
theorem powers_person : powersOf all .person = 11 := by decide +kernel
theorem powers_districtMagistrate : powersOf all .districtMagistrate = 3 := by decide +kernel
theorem powers_judge : powersOf all .judge = 1 := by decide +kernel
theorem powers_magistrate : powersOf all .magistrate = 1 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 7 := by decide +kernel

end IndiaLaw.Acts.Rules.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002
