import IndiaLaw.Acts.Rules.InsuranceAct1938.Rules.R1
import IndiaLaw.Acts.Rules.InsuranceAct1938.Rules.R2
import IndiaLaw.Acts.Rules.InsuranceAct1938.Rules.R3
import IndiaLaw.Acts.Rules.InsuranceAct1938.Rules.R4

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.InsuranceAct1938

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3 ++ rulesR4

theorem rule_phrases : all.length = 822 := by decide +kernel

theorem count_power : count all .power = 189 := by decide +kernel
theorem count_duty : count all .duty = 419 := by decide +kernel
theorem count_prohibition : count all .prohibition = 92 := by decide +kernel
theorem count_right : count all .right = 9 := by decide +kernel
theorem count_definition : count all .definition = 87 := by decide +kernel
theorem count_establishes : count all .establishes = 7 := by decide +kernel
theorem count_saving : count all .saving = 3 := by decide +kernel
theorem count_penalty : count all .penalty = 16 := by decide +kernel

theorem powers_person : powersOf all .person = 19 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 9 := by decide +kernel
theorem powers_administrator : powersOf all .administrator = 7 := by decide +kernel
theorem powers_court : powersOf all .court = 5 := by decide +kernel
theorem powers_parliament : powersOf all .parliament = 1 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 23 := by decide +kernel

end IndiaLaw.Acts.Rules.InsuranceAct1938
