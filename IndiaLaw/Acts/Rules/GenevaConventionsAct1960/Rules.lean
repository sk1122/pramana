import IndiaLaw.Acts.Rules.GenevaConventionsAct1960.Rules.R1
import IndiaLaw.Acts.Rules.GenevaConventionsAct1960.Rules.R2
import IndiaLaw.Acts.Rules.GenevaConventionsAct1960.Rules.R3
import IndiaLaw.Acts.Rules.GenevaConventionsAct1960.Rules.R4
import IndiaLaw.Acts.Rules.GenevaConventionsAct1960.Rules.R5
import IndiaLaw.Acts.Rules.GenevaConventionsAct1960.Rules.R6
import IndiaLaw.Acts.Rules.GenevaConventionsAct1960.Rules.R7
import IndiaLaw.Acts.Rules.GenevaConventionsAct1960.Rules.R8

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.GenevaConventionsAct1960

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3 ++ rulesR4 ++ rulesR5 ++ rulesR6 ++ rulesR7 ++ rulesR8

theorem rule_phrases : all.length = 1777 := by decide +kernel

theorem count_power : count all .power = 232 := by decide +kernel
theorem count_duty : count all .duty = 1270 := by decide +kernel
theorem count_prohibition : count all .prohibition = 203 := by decide +kernel
theorem count_right : count all .right = 50 := by decide +kernel
theorem count_definition : count all .definition = 17 := by decide +kernel
theorem count_establishes : count all .establishes = 0 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 5 := by decide +kernel

theorem powers_person : powersOf all .person = 20 := by decide +kernel
theorem powers_court : powersOf all .court = 9 := by decide +kernel
theorem powers_accused : powersOf all .accused = 4 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 2 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 32 := by decide +kernel

end IndiaLaw.Acts.Rules.GenevaConventionsAct1960
