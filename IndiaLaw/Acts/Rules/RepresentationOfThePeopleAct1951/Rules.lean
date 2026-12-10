import IndiaLaw.Acts.Rules.RepresentationOfThePeopleAct1951.Rules.R1
import IndiaLaw.Acts.Rules.RepresentationOfThePeopleAct1951.Rules.R2
import IndiaLaw.Acts.Rules.RepresentationOfThePeopleAct1951.Rules.R3

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.RepresentationOfThePeopleAct1951

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3

theorem rule_phrases : all.length = 650 := by decide +kernel

theorem count_power : count all .power = 85 := by decide +kernel
theorem count_duty : count all .duty = 385 := by decide +kernel
theorem count_prohibition : count all .prohibition = 75 := by decide +kernel
theorem count_right : count all .right = 10 := by decide +kernel
theorem count_definition : count all .definition = 65 := by decide +kernel
theorem count_establishes : count all .establishes = 5 := by decide +kernel
theorem count_saving : count all .saving = 1 := by decide +kernel
theorem count_penalty : count all .penalty = 24 := by decide +kernel

theorem powers_person : powersOf all .person = 13 := by decide +kernel
theorem powers_electionCommission : powersOf all .electionCommission = 9 := by decide +kernel
theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 7 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 5 := by decide +kernel
theorem powers_commission : powersOf all .commission = 3 := by decide +kernel
theorem powers_houseOfThePeople : powersOf all .houseOfThePeople = 2 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 103 := by decide +kernel

end IndiaLaw.Acts.Rules.RepresentationOfThePeopleAct1951
