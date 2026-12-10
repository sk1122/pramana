import IndiaLaw.Acts.Rules.DelhiPoliceAct1978.Rules.R1
import IndiaLaw.Acts.Rules.DelhiPoliceAct1978.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.DelhiPoliceAct1978

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 418 := by decide +kernel

theorem count_power : count all .power = 104 := by decide +kernel
theorem count_duty : count all .duty = 225 := by decide +kernel
theorem count_prohibition : count all .prohibition = 39 := by decide +kernel
theorem count_right : count all .right = 2 := by decide +kernel
theorem count_definition : count all .definition = 35 := by decide +kernel
theorem count_establishes : count all .establishes = 2 := by decide +kernel
theorem count_saving : count all .saving = 1 := by decide +kernel
theorem count_penalty : count all .penalty = 10 := by decide +kernel

theorem powers_policeOfficer : powersOf all .policeOfficer = 16 := by decide +kernel
theorem powers_administrator : powersOf all .administrator = 12 := by decide +kernel
theorem powers_person : powersOf all .person = 10 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 2 := by decide +kernel
theorem powers_magistrate : powersOf all .magistrate = 2 := by decide +kernel
theorem powers_state : powersOf all .state = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 43 := by decide +kernel

end IndiaLaw.Acts.Rules.DelhiPoliceAct1978
