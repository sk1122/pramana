import IndiaLaw.Acts.Rules.MentalHealthcareAct2017.Rules.R1
import IndiaLaw.Acts.Rules.MentalHealthcareAct2017.Rules.R2
import IndiaLaw.Acts.Rules.MentalHealthcareAct2017.Rules.R3

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.MentalHealthcareAct2017

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3

theorem rule_phrases : all.length = 609 := by decide +kernel

theorem count_power : count all .power = 102 := by decide +kernel
theorem count_duty : count all .duty = 353 := by decide +kernel
theorem count_prohibition : count all .prohibition = 46 := by decide +kernel
theorem count_right : count all .right = 27 := by decide +kernel
theorem count_definition : count all .definition = 64 := by decide +kernel
theorem count_establishes : count all .establishes = 11 := by decide +kernel
theorem count_saving : count all .saving = 2 := by decide +kernel
theorem count_penalty : count all .penalty = 4 := by decide +kernel

theorem powers_person : powersOf all .person = 25 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 10 := by decide +kernel
theorem powers_state : powersOf all .state = 6 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 5 := by decide +kernel
theorem powers_magistrate : powersOf all .magistrate = 3 := by decide +kernel
theorem powers_government : powersOf all .government = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 62 := by decide +kernel

end IndiaLaw.Acts.Rules.MentalHealthcareAct2017
