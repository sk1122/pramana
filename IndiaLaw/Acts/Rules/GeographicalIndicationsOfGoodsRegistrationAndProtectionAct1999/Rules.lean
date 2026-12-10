import IndiaLaw.Acts.Rules.GeographicalIndicationsOfGoodsRegistrationAndProtectionAct1999.Rules.R1
import IndiaLaw.Acts.Rules.GeographicalIndicationsOfGoodsRegistrationAndProtectionAct1999.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.GeographicalIndicationsOfGoodsRegistrationAndProtectionAct1999

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 293 := by decide +kernel

theorem count_power : count all .power = 73 := by decide +kernel
theorem count_duty : count all .duty = 131 := by decide +kernel
theorem count_prohibition : count all .prohibition = 34 := by decide +kernel
theorem count_right : count all .right = 9 := by decide +kernel
theorem count_definition : count all .definition = 34 := by decide +kernel
theorem count_establishes : count all .establishes = 5 := by decide +kernel
theorem count_saving : count all .saving = 3 := by decide +kernel
theorem count_penalty : count all .penalty = 4 := by decide +kernel

theorem powers_person : powersOf all .person = 10 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 7 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 6 := by decide +kernel
theorem powers_court : powersOf all .court = 3 := by decide +kernel
theorem powers_whoever : powersOf all .whoever = 1 := by decide +kernel
theorem powers_policeOfficer : powersOf all .policeOfficer = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 12 := by decide +kernel

end IndiaLaw.Acts.Rules.GeographicalIndicationsOfGoodsRegistrationAndProtectionAct1999
