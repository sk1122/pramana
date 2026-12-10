import IndiaLaw.Acts.Rules.Bns.Rules.R1
import IndiaLaw.Acts.Rules.Bns.Rules.R2
import IndiaLaw.Acts.Rules.Bns.Rules.R3
import IndiaLaw.Acts.Rules.Bns.Rules.R4

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.Bns

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3 ++ rulesR4

theorem rule_phrases : all.length = 966 := by decide +kernel

theorem count_power : count all .power = 50 := by decide +kernel
theorem count_duty : count all .duty = 148 := by decide +kernel
theorem count_prohibition : count all .prohibition = 113 := by decide +kernel
theorem count_right : count all .right = 10 := by decide +kernel
theorem count_definition : count all .definition = 108 := by decide +kernel
theorem count_establishes : count all .establishes = 0 := by decide +kernel
theorem count_saving : count all .saving = 1 := by decide +kernel
theorem count_penalty : count all .penalty = 591 := by decide +kernel

theorem powers_person : powersOf all .person = 11 := by decide +kernel
theorem powers_court : powersOf all .court = 3 := by decide +kernel
theorem powers_government : powersOf all .government = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 13 := by decide +kernel

end IndiaLaw.Acts.Rules.Bns
