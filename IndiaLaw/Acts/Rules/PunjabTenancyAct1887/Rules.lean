import IndiaLaw.Acts.Rules.PunjabTenancyAct1887.Rules.R1
import IndiaLaw.Acts.Rules.PunjabTenancyAct1887.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.PunjabTenancyAct1887

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 310 := by decide +kernel

theorem count_power : count all .power = 91 := by decide +kernel
theorem count_duty : count all .duty = 131 := by decide +kernel
theorem count_prohibition : count all .prohibition = 45 := by decide +kernel
theorem count_right : count all .right = 9 := by decide +kernel
theorem count_definition : count all .definition = 24 := by decide +kernel
theorem count_establishes : count all .establishes = 2 := by decide +kernel
theorem count_saving : count all .saving = 4 := by decide +kernel
theorem count_penalty : count all .penalty = 4 := by decide +kernel

theorem powers_court : powersOf all .court = 22 := by decide +kernel
theorem powers_government : powersOf all .government = 5 := by decide +kernel
theorem powers_person : powersOf all .person = 3 := by decide +kernel
theorem powers_governor : powersOf all .governor = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 17 := by decide +kernel

end IndiaLaw.Acts.Rules.PunjabTenancyAct1887
