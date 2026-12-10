import IndiaLaw.Acts.Rules.Bnss.Rules.R1
import IndiaLaw.Acts.Rules.Bnss.Rules.R2
import IndiaLaw.Acts.Rules.Bnss.Rules.R3
import IndiaLaw.Acts.Rules.Bnss.Rules.R4
import IndiaLaw.Acts.Rules.Bnss.Rules.R5
import IndiaLaw.Acts.Rules.Bnss.Rules.R6
import IndiaLaw.Acts.Rules.Bnss.Rules.R7
import IndiaLaw.Acts.Rules.Bnss.Rules.R8
import IndiaLaw.Acts.Rules.Bnss.Rules.R9

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.Bnss

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3 ++ rulesR4 ++ rulesR5 ++ rulesR6 ++ rulesR7 ++ rulesR8 ++ rulesR9

theorem rule_phrases : all.length = 2190 := by decide +kernel

theorem count_power : count all .power = 777 := by decide +kernel
theorem count_duty : count all .duty = 1197 := by decide +kernel
theorem count_prohibition : count all .prohibition = 152 := by decide +kernel
theorem count_right : count all .right = 12 := by decide +kernel
theorem count_definition : count all .definition = 115 := by decide +kernel
theorem count_establishes : count all .establishes = 11 := by decide +kernel
theorem count_saving : count all .saving = 24 := by decide +kernel
theorem count_penalty : count all .penalty = 2 := by decide +kernel

theorem powers_court : powersOf all .court = 123 := by decide +kernel
theorem powers_magistrate : powersOf all .magistrate = 106 := by decide +kernel
theorem powers_person : powersOf all .person = 79 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 38 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 25 := by decide +kernel
theorem powers_accused : powersOf all .accused = 25 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 634 := by decide +kernel

end IndiaLaw.Acts.Rules.Bnss
