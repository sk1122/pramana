import IndiaLaw.Acts.Rules.UnlawfulActivitiesPreventionAct1967.Rules.R1
import IndiaLaw.Acts.Rules.UnlawfulActivitiesPreventionAct1967.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.UnlawfulActivitiesPreventionAct1967

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 276 := by decide +kernel

theorem count_power : count all .power = 50 := by decide +kernel
theorem count_duty : count all .duty = 102 := by decide +kernel
theorem count_prohibition : count all .prohibition = 25 := by decide +kernel
theorem count_right : count all .right = 3 := by decide +kernel
theorem count_definition : count all .definition = 47 := by decide +kernel
theorem count_establishes : count all .establishes = 1 := by decide +kernel
theorem count_saving : count all .saving = 2 := by decide +kernel
theorem count_penalty : count all .penalty = 46 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 13 := by decide +kernel
theorem powers_court : powersOf all .court = 8 := by decide +kernel
theorem powers_person : powersOf all .person = 4 := by decide +kernel
theorem powers_government : powersOf all .government = 2 := by decide +kernel
theorem powers_districtMagistrate : powersOf all .districtMagistrate = 2 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 2 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 49 := by decide +kernel

end IndiaLaw.Acts.Rules.UnlawfulActivitiesPreventionAct1967
