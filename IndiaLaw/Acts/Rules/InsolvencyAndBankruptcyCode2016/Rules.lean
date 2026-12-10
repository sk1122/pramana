import IndiaLaw.Acts.Rules.InsolvencyAndBankruptcyCode2016.Rules.R1
import IndiaLaw.Acts.Rules.InsolvencyAndBankruptcyCode2016.Rules.R2
import IndiaLaw.Acts.Rules.InsolvencyAndBankruptcyCode2016.Rules.R3
import IndiaLaw.Acts.Rules.InsolvencyAndBankruptcyCode2016.Rules.R4
import IndiaLaw.Acts.Rules.InsolvencyAndBankruptcyCode2016.Rules.R5
import IndiaLaw.Acts.Rules.InsolvencyAndBankruptcyCode2016.Rules.R6
import IndiaLaw.Acts.Rules.InsolvencyAndBankruptcyCode2016.Rules.R7

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.InsolvencyAndBankruptcyCode2016

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3 ++ rulesR4 ++ rulesR5 ++ rulesR6 ++ rulesR7

theorem rule_phrases : all.length = 1512 := by decide +kernel

theorem count_power : count all .power = 250 := by decide +kernel
theorem count_duty : count all .duty = 864 := by decide +kernel
theorem count_prohibition : count all .prohibition = 178 := by decide +kernel
theorem count_right : count all .right = 31 := by decide +kernel
theorem count_definition : count all .definition = 159 := by decide +kernel
theorem count_establishes : count all .establishes = 7 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 23 := by decide +kernel

theorem powers_person : powersOf all .person = 26 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 16 := by decide +kernel
theorem powers_supremeCourt : powersOf all .supremeCourt = 2 := by decide +kernel
theorem powers_president : powersOf all .president = 1 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 21 := by decide +kernel

end IndiaLaw.Acts.Rules.InsolvencyAndBankruptcyCode2016
