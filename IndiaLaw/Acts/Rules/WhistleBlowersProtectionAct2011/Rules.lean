import IndiaLaw.Acts.Rules.WhistleBlowersProtectionAct2011.Rules.R1

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.WhistleBlowersProtectionAct2011

def all : List Rule := rulesR1

theorem rule_phrases : all.length = 104 := by decide +kernel

theorem count_power : count all .power = 15 := by decide +kernel
theorem count_duty : count all .duty = 51 := by decide +kernel
theorem count_prohibition : count all .prohibition = 14 := by decide +kernel
theorem count_right : count all .right = 0 := by decide +kernel
theorem count_definition : count all .definition = 17 := by decide +kernel
theorem count_establishes : count all .establishes = 0 := by decide +kernel
theorem count_saving : count all .saving = 1 := by decide +kernel
theorem count_penalty : count all .penalty = 6 := by decide +kernel

theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 2 := by decide +kernel
theorem powers_government : powersOf all .government = 2 := by decide +kernel
theorem powers_person : powersOf all .person = 1 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 1 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 16 := by decide +kernel

end IndiaLaw.Acts.Rules.WhistleBlowersProtectionAct2011
