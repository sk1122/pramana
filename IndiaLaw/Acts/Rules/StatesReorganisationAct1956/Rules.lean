import IndiaLaw.Acts.Rules.StatesReorganisationAct1956.Rules.R1
import IndiaLaw.Acts.Rules.StatesReorganisationAct1956.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.StatesReorganisationAct1956

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 480 := by decide +kernel

theorem count_power : count all .power = 33 := by decide +kernel
theorem count_duty : count all .duty = 339 := by decide +kernel
theorem count_prohibition : count all .prohibition = 15 := by decide +kernel
theorem count_right : count all .right = 14 := by decide +kernel
theorem count_definition : count all .definition = 40 := by decide +kernel
theorem count_establishes : count all .establishes = 27 := by decide +kernel
theorem count_saving : count all .saving = 7 := by decide +kernel
theorem count_penalty : count all .penalty = 5 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 11 := by decide +kernel
theorem powers_state : powersOf all .state = 5 := by decide +kernel
theorem powers_president : powersOf all .president = 3 := by decide +kernel
theorem powers_chairman : powersOf all .chairman = 1 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 1 := by decide +kernel
theorem powers_chiefJusticeOfIndia : powersOf all .chiefJusticeOfIndia = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 157 := by decide +kernel

end IndiaLaw.Acts.Rules.StatesReorganisationAct1956
