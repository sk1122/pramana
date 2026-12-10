import IndiaLaw.Acts.Rules.CompaniesAct2013.Rules.R1
import IndiaLaw.Acts.Rules.CompaniesAct2013.Rules.R2
import IndiaLaw.Acts.Rules.CompaniesAct2013.Rules.R3
import IndiaLaw.Acts.Rules.CompaniesAct2013.Rules.R4
import IndiaLaw.Acts.Rules.CompaniesAct2013.Rules.R5
import IndiaLaw.Acts.Rules.CompaniesAct2013.Rules.R6
import IndiaLaw.Acts.Rules.CompaniesAct2013.Rules.R7
import IndiaLaw.Acts.Rules.CompaniesAct2013.Rules.R8
import IndiaLaw.Acts.Rules.CompaniesAct2013.Rules.R9
import IndiaLaw.Acts.Rules.CompaniesAct2013.Rules.R10
import IndiaLaw.Acts.Rules.CompaniesAct2013.Rules.R11
import IndiaLaw.Acts.Rules.CompaniesAct2013.Rules.R12
import IndiaLaw.Acts.Rules.CompaniesAct2013.Rules.R13
import IndiaLaw.Acts.Rules.CompaniesAct2013.Rules.R14
import IndiaLaw.Acts.Rules.CompaniesAct2013.Rules.R15
import IndiaLaw.Acts.Rules.CompaniesAct2013.Rules.R16

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.CompaniesAct2013

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3 ++ rulesR4 ++ rulesR5 ++ rulesR6 ++ rulesR7 ++ rulesR8 ++ rulesR9 ++ rulesR10 ++ rulesR11 ++ rulesR12 ++ rulesR13 ++ rulesR14 ++ rulesR15 ++ rulesR16

theorem rule_phrases : all.length = 3882 := by decide +kernel

theorem count_power : count all .power = 647 := by decide +kernel
theorem count_duty : count all .duty = 2240 := by decide +kernel
theorem count_prohibition : count all .prohibition = 425 := by decide +kernel
theorem count_right : count all .right = 76 := by decide +kernel
theorem count_definition : count all .definition = 288 := by decide +kernel
theorem count_establishes : count all .establishes = 22 := by decide +kernel
theorem count_saving : count all .saving = 22 := by decide +kernel
theorem count_penalty : count all .penalty = 162 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 103 := by decide +kernel
theorem powers_person : powersOf all .person = 44 := by decide +kernel
theorem powers_court : powersOf all .court = 14 := by decide +kernel
theorem powers_government : powersOf all .government = 5 := by decide +kernel
theorem powers_state : powersOf all .state = 5 := by decide +kernel
theorem powers_chairman : powersOf all .chairman = 2 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 100 := by decide +kernel

end IndiaLaw.Acts.Rules.CompaniesAct2013
