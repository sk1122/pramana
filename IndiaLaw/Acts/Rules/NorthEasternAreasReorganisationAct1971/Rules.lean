import IndiaLaw.Acts.Rules.NorthEasternAreasReorganisationAct1971.Rules.R1
import IndiaLaw.Acts.Rules.NorthEasternAreasReorganisationAct1971.Rules.R2
import IndiaLaw.Acts.Rules.NorthEasternAreasReorganisationAct1971.Rules.R3

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.NorthEasternAreasReorganisationAct1971

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3

theorem rule_phrases : all.length = 514 := by decide +kernel

theorem count_power : count all .power = 44 := by decide +kernel
theorem count_duty : count all .duty = 370 := by decide +kernel
theorem count_prohibition : count all .prohibition = 12 := by decide +kernel
theorem count_right : count all .right = 8 := by decide +kernel
theorem count_definition : count all .definition = 62 := by decide +kernel
theorem count_establishes : count all .establishes = 10 := by decide +kernel
theorem count_saving : count all .saving = 7 := by decide +kernel
theorem count_penalty : count all .penalty = 1 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 13 := by decide +kernel
theorem powers_president : powersOf all .president = 6 := by decide +kernel
theorem powers_governor : powersOf all .governor = 4 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 3 := by decide +kernel
theorem powers_state : powersOf all .state = 2 := by decide +kernel
theorem powers_court : powersOf all .court = 2 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 137 := by decide +kernel

end IndiaLaw.Acts.Rules.NorthEasternAreasReorganisationAct1971
