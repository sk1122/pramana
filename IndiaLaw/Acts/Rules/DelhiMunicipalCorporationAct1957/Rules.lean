import IndiaLaw.Acts.Rules.DelhiMunicipalCorporationAct1957.Rules.R1
import IndiaLaw.Acts.Rules.DelhiMunicipalCorporationAct1957.Rules.R2
import IndiaLaw.Acts.Rules.DelhiMunicipalCorporationAct1957.Rules.R3
import IndiaLaw.Acts.Rules.DelhiMunicipalCorporationAct1957.Rules.R4
import IndiaLaw.Acts.Rules.DelhiMunicipalCorporationAct1957.Rules.R5
import IndiaLaw.Acts.Rules.DelhiMunicipalCorporationAct1957.Rules.R6
import IndiaLaw.Acts.Rules.DelhiMunicipalCorporationAct1957.Rules.R7

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.DelhiMunicipalCorporationAct1957

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3 ++ rulesR4 ++ rulesR5 ++ rulesR6 ++ rulesR7

theorem rule_phrases : all.length = 1623 := by decide +kernel

theorem count_power : count all .power = 357 := by decide +kernel
theorem count_duty : count all .duty = 917 := by decide +kernel
theorem count_prohibition : count all .prohibition = 146 := by decide +kernel
theorem count_right : count all .right = 18 := by decide +kernel
theorem count_definition : count all .definition = 141 := by decide +kernel
theorem count_establishes : count all .establishes = 14 := by decide +kernel
theorem count_saving : count all .saving = 2 := by decide +kernel
theorem count_penalty : count all .penalty = 28 := by decide +kernel

theorem powers_person : powersOf all .person = 42 := by decide +kernel
theorem powers_government : powersOf all .government = 26 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 14 := by decide +kernel
theorem powers_electionCommission : powersOf all .electionCommission = 4 := by decide +kernel
theorem powers_court : powersOf all .court = 4 := by decide +kernel
theorem powers_commission : powersOf all .commission = 3 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 58 := by decide +kernel

end IndiaLaw.Acts.Rules.DelhiMunicipalCorporationAct1957
