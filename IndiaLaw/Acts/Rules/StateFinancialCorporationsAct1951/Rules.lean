import IndiaLaw.Acts.Rules.StateFinancialCorporationsAct1951.Rules.R1
import IndiaLaw.Acts.Rules.StateFinancialCorporationsAct1951.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.StateFinancialCorporationsAct1951

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 355 := by decide +kernel

theorem count_power : count all .power = 83 := by decide +kernel
theorem count_duty : count all .duty = 193 := by decide +kernel
theorem count_prohibition : count all .prohibition = 34 := by decide +kernel
theorem count_right : count all .right = 9 := by decide +kernel
theorem count_definition : count all .definition = 31 := by decide +kernel
theorem count_establishes : count all .establishes = 2 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 3 := by decide +kernel

theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 16 := by decide +kernel
theorem powers_state : powersOf all .state = 7 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 4 := by decide +kernel
theorem powers_court : powersOf all .court = 2 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 1 := by decide +kernel
theorem powers_person : powersOf all .person = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 18 := by decide +kernel

end IndiaLaw.Acts.Rules.StateFinancialCorporationsAct1951
