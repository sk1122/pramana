import IndiaLaw.Acts.Rules.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct201.Rules.R1
import IndiaLaw.Acts.Rules.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct201.Rules.R2
import IndiaLaw.Acts.Rules.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct201.Rules.R3

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct201

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3

theorem rule_phrases : all.length = 540 := by decide +kernel

theorem count_power : count all .power = 65 := by decide +kernel
theorem count_duty : count all .duty = 365 := by decide +kernel
theorem count_prohibition : count all .prohibition = 33 := by decide +kernel
theorem count_right : count all .right = 6 := by decide +kernel
theorem count_definition : count all .definition = 56 := by decide +kernel
theorem count_establishes : count all .establishes = 1 := by decide +kernel
theorem count_saving : count all .saving = 1 := by decide +kernel
theorem count_penalty : count all .penalty = 13 := by decide +kernel

theorem powers_government : powersOf all .government = 14 := by decide +kernel
theorem powers_person : powersOf all .person = 7 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 4 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 4 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 33 := by decide +kernel

end IndiaLaw.Acts.Rules.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct201
