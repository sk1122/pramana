import IndiaLaw.Constitution.Rules.R1
import IndiaLaw.Constitution.Rules.R2
import IndiaLaw.Constitution.Rules.R3
import IndiaLaw.Constitution.Rules.R4
import IndiaLaw.Constitution.Rules.R5
import IndiaLaw.Constitution.Rules.R6
import IndiaLaw.Constitution.Rules.R7
import IndiaLaw.Constitution.Rules.R8

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Constitution.Rules

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3 ++ rulesR4 ++ rulesR5 ++ rulesR6 ++ rulesR7 ++ rulesR8

theorem rule_phrases : all.length = 1978 := by decide +kernel

theorem count_power : count all .power = 450 := by decide +kernel
theorem count_duty : count all .duty = 1153 := by decide +kernel
theorem count_prohibition : count all .prohibition = 246 := by decide +kernel
theorem count_right : count all .right = 40 := by decide +kernel
theorem count_definition : count all .definition = 183 := by decide +kernel
theorem count_establishes : count all .establishes = 83 := by decide +kernel
theorem count_saving : count all .saving = 62 := by decide +kernel

theorem powers_legislatureOfTheState : powersOf all .legislatureOfTheState = 69 := by decide +kernel
theorem powers_parliament : powersOf all .parliament = 63 := by decide +kernel
theorem powers_president : powersOf all .president = 63 := by decide +kernel
theorem powers_governor : powersOf all .governor = 45 := by decide +kernel
theorem powers_state : powersOf all .state = 24 := by decide +kernel
theorem powers_regionalCouncil : powersOf all .regionalCouncil = 18 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 638 := by decide +kernel

end IndiaLaw.Constitution.Rules
