import IndiaLaw.Acts.Rules.BombayReorganisationAct1960.Rules.R1
import IndiaLaw.Acts.Rules.BombayReorganisationAct1960.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.BombayReorganisationAct1960

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 346 := by decide +kernel

theorem count_power : count all .power = 20 := by decide +kernel
theorem count_duty : count all .duty = 245 := by decide +kernel
theorem count_prohibition : count all .prohibition = 10 := by decide +kernel
theorem count_right : count all .right = 6 := by decide +kernel
theorem count_definition : count all .definition = 49 := by decide +kernel
theorem count_establishes : count all .establishes = 9 := by decide +kernel
theorem count_saving : count all .saving = 6 := by decide +kernel
theorem count_penalty : count all .penalty = 1 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 8 := by decide +kernel
theorem powers_president : powersOf all .president = 2 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 1 := by decide +kernel
theorem powers_governor : powersOf all .governor = 1 := by decide +kernel
theorem powers_judge : powersOf all .judge = 1 := by decide +kernel
theorem powers_government : powersOf all .government = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 67 := by decide +kernel

end IndiaLaw.Acts.Rules.BombayReorganisationAct1960
