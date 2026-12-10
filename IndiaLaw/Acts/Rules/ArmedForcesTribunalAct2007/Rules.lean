import IndiaLaw.Acts.Rules.ArmedForcesTribunalAct2007.Rules.R1

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.ArmedForcesTribunalAct2007

def all : List Rule := rulesR1

theorem rule_phrases : all.length = 152 := by decide +kernel

theorem count_power : count all .power = 34 := by decide +kernel
theorem count_duty : count all .duty = 76 := by decide +kernel
theorem count_prohibition : count all .prohibition = 15 := by decide +kernel
theorem count_right : count all .right = 1 := by decide +kernel
theorem count_definition : count all .definition = 23 := by decide +kernel
theorem count_establishes : count all .establishes = 3 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 0 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 5 := by decide +kernel
theorem powers_person : powersOf all .person = 3 := by decide +kernel
theorem powers_court : powersOf all .court = 2 := by decide +kernel
theorem powers_supremeCourt : powersOf all .supremeCourt = 2 := by decide +kernel
theorem powers_president : powersOf all .president = 1 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 10 := by decide +kernel

end IndiaLaw.Acts.Rules.ArmedForcesTribunalAct2007
