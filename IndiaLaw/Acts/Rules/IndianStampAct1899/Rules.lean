import IndiaLaw.Acts.Rules.IndianStampAct1899.Rules.R1
import IndiaLaw.Acts.Rules.IndianStampAct1899.Rules.R2
import IndiaLaw.Acts.Rules.IndianStampAct1899.Rules.R3
import IndiaLaw.Acts.Rules.IndianStampAct1899.Rules.R4
import IndiaLaw.Acts.Rules.IndianStampAct1899.Rules.R5

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.IndianStampAct1899

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3 ++ rulesR4 ++ rulesR5

theorem rule_phrases : all.length = 1233 := by decide +kernel

theorem count_power : count all .power = 134 := by decide +kernel
theorem count_duty : count all .duty = 873 := by decide +kernel
theorem count_prohibition : count all .prohibition = 100 := by decide +kernel
theorem count_right : count all .right = 6 := by decide +kernel
theorem count_definition : count all .definition = 104 := by decide +kernel
theorem count_establishes : count all .establishes = 2 := by decide +kernel
theorem count_saving : count all .saving = 2 := by decide +kernel
theorem count_penalty : count all .penalty = 12 := by decide +kernel

theorem powers_person : powersOf all .person = 30 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 14 := by decide +kernel
theorem powers_government : powersOf all .government = 6 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 4 := by decide +kernel
theorem powers_court : powersOf all .court = 3 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 22 := by decide +kernel

end IndiaLaw.Acts.Rules.IndianStampAct1899
