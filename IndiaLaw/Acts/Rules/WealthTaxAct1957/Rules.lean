import IndiaLaw.Acts.Rules.WealthTaxAct1957.Rules.R1
import IndiaLaw.Acts.Rules.WealthTaxAct1957.Rules.R2
import IndiaLaw.Acts.Rules.WealthTaxAct1957.Rules.R3
import IndiaLaw.Acts.Rules.WealthTaxAct1957.Rules.R4

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.WealthTaxAct1957

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3 ++ rulesR4

theorem rule_phrases : all.length = 939 := by decide +kernel

theorem count_power : count all .power = 204 := by decide +kernel
theorem count_duty : count all .duty = 456 := by decide +kernel
theorem count_prohibition : count all .prohibition = 98 := by decide +kernel
theorem count_right : count all .right = 9 := by decide +kernel
theorem count_definition : count all .definition = 143 := by decide +kernel
theorem count_establishes : count all .establishes = 5 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 24 := by decide +kernel

theorem powers_person : powersOf all .person = 33 := by decide +kernel
theorem powers_commission : powersOf all .commission = 10 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 5 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 5 := by decide +kernel
theorem powers_supremeCourt : powersOf all .supremeCourt = 3 := by decide +kernel
theorem powers_chairman : powersOf all .chairman = 3 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 33 := by decide +kernel

end IndiaLaw.Acts.Rules.WealthTaxAct1957
