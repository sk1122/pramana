import IndiaLaw.Acts.Rules.IndianSuccessionAct1925.Rules.R1
import IndiaLaw.Acts.Rules.IndianSuccessionAct1925.Rules.R2
import IndiaLaw.Acts.Rules.IndianSuccessionAct1925.Rules.R3
import IndiaLaw.Acts.Rules.IndianSuccessionAct1925.Rules.R4

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.IndianSuccessionAct1925

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3 ++ rulesR4

theorem rule_phrases : all.length = 767 := by decide +kernel

theorem count_power : count all .power = 146 := by decide +kernel
theorem count_duty : count all .duty = 480 := by decide +kernel
theorem count_prohibition : count all .prohibition = 72 := by decide +kernel
theorem count_right : count all .right = 27 := by decide +kernel
theorem count_definition : count all .definition = 32 := by decide +kernel
theorem count_establishes : count all .establishes = 2 := by decide +kernel
theorem count_saving : count all .saving = 5 := by decide +kernel
theorem count_penalty : count all .penalty = 3 := by decide +kernel

theorem powers_judge : powersOf all .judge = 17 := by decide +kernel
theorem powers_person : powersOf all .person = 15 := by decide +kernel
theorem powers_court : powersOf all .court = 12 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 6 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 4 := by decide +kernel
theorem powers_state : powersOf all .state = 2 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 71 := by decide +kernel

end IndiaLaw.Acts.Rules.IndianSuccessionAct1925
