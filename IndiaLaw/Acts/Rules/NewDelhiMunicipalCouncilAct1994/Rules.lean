import IndiaLaw.Acts.Rules.NewDelhiMunicipalCouncilAct1994.Rules.R1
import IndiaLaw.Acts.Rules.NewDelhiMunicipalCouncilAct1994.Rules.R2
import IndiaLaw.Acts.Rules.NewDelhiMunicipalCouncilAct1994.Rules.R3
import IndiaLaw.Acts.Rules.NewDelhiMunicipalCouncilAct1994.Rules.R4
import IndiaLaw.Acts.Rules.NewDelhiMunicipalCouncilAct1994.Rules.R5
import IndiaLaw.Acts.Rules.NewDelhiMunicipalCouncilAct1994.Rules.R6

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.NewDelhiMunicipalCouncilAct1994

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3 ++ rulesR4 ++ rulesR5 ++ rulesR6

theorem rule_phrases : all.length = 1425 := by decide +kernel

theorem count_power : count all .power = 355 := by decide +kernel
theorem count_duty : count all .duty = 781 := by decide +kernel
theorem count_prohibition : count all .prohibition = 129 := by decide +kernel
theorem count_right : count all .right = 16 := by decide +kernel
theorem count_definition : count all .definition = 117 := by decide +kernel
theorem count_establishes : count all .establishes = 10 := by decide +kernel
theorem count_saving : count all .saving = 3 := by decide +kernel
theorem count_penalty : count all .penalty = 14 := by decide +kernel

theorem powers_person : powersOf all .person = 37 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 24 := by decide +kernel
theorem powers_government : powersOf all .government = 6 := by decide +kernel
theorem powers_court : powersOf all .court = 4 := by decide +kernel
theorem powers_administrator : powersOf all .administrator = 1 := by decide +kernel
theorem powers_commission : powersOf all .commission = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 36 := by decide +kernel

end IndiaLaw.Acts.Rules.NewDelhiMunicipalCouncilAct1994
