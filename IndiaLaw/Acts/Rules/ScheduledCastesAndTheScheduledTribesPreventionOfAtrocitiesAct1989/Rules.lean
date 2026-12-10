import IndiaLaw.Acts.Rules.ScheduledCastesAndTheScheduledTribesPreventionOfAtrocitiesAct1989.Rules.R1

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.ScheduledCastesAndTheScheduledTribesPreventionOfAtrocitiesAct1989

def all : List Rule := rulesR1

theorem rule_phrases : all.length = 130 := by decide +kernel

theorem count_power : count all .power = 17 := by decide +kernel
theorem count_duty : count all .duty = 62 := by decide +kernel
theorem count_prohibition : count all .prohibition = 13 := by decide +kernel
theorem count_right : count all .right = 5 := by decide +kernel
theorem count_definition : count all .definition = 18 := by decide +kernel
theorem count_establishes : count all .establishes = 0 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 15 := by decide +kernel

theorem powers_court : powersOf all .court = 8 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 2 := by decide +kernel
theorem powers_superintendentOfPolice : powersOf all .superintendentOfPolice = 1 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 32 := by decide +kernel

end IndiaLaw.Acts.Rules.ScheduledCastesAndTheScheduledTribesPreventionOfAtrocitiesAct1989
