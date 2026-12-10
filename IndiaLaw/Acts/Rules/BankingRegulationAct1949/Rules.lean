import IndiaLaw.Acts.Rules.BankingRegulationAct1949.Rules.R1
import IndiaLaw.Acts.Rules.BankingRegulationAct1949.Rules.R2
import IndiaLaw.Acts.Rules.BankingRegulationAct1949.Rules.R3
import IndiaLaw.Acts.Rules.BankingRegulationAct1949.Rules.R4

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.BankingRegulationAct1949

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3 ++ rulesR4

theorem rule_phrases : all.length = 945 := by decide +kernel

theorem count_power : count all .power = 200 := by decide +kernel
theorem count_duty : count all .duty = 517 := by decide +kernel
theorem count_prohibition : count all .prohibition = 108 := by decide +kernel
theorem count_right : count all .right = 9 := by decide +kernel
theorem count_definition : count all .definition = 86 := by decide +kernel
theorem count_establishes : count all .establishes = 7 := by decide +kernel
theorem count_saving : count all .saving = 7 := by decide +kernel
theorem count_penalty : count all .penalty = 11 := by decide +kernel

theorem powers_highCourt : powersOf all .highCourt = 28 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 26 := by decide +kernel
theorem powers_person : powersOf all .person = 17 := by decide +kernel
theorem powers_court : powersOf all .court = 3 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 2 := by decide +kernel
theorem powers_chiefJudicialMagistrate : powersOf all .chiefJudicialMagistrate = 2 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 46 := by decide +kernel

end IndiaLaw.Acts.Rules.BankingRegulationAct1949
