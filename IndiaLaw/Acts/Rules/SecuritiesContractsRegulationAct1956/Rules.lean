import IndiaLaw.Acts.Rules.SecuritiesContractsRegulationAct1956.Rules.R1
import IndiaLaw.Acts.Rules.SecuritiesContractsRegulationAct1956.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.SecuritiesContractsRegulationAct1956

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 343 := by decide +kernel

theorem count_power : count all .power = 95 := by decide +kernel
theorem count_duty : count all .duty = 150 := by decide +kernel
theorem count_prohibition : count all .prohibition = 37 := by decide +kernel
theorem count_right : count all .right = 4 := by decide +kernel
theorem count_definition : count all .definition = 41 := by decide +kernel
theorem count_establishes : count all .establishes = 1 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 15 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 19 := by decide +kernel
theorem powers_person : powersOf all .person = 11 := by decide +kernel
theorem powers_state : powersOf all .state = 3 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 1 := by decide +kernel
theorem powers_government : powersOf all .government = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 19 := by decide +kernel

end IndiaLaw.Acts.Rules.SecuritiesContractsRegulationAct1956
