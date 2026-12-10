import IndiaLaw.Acts.Rules.MotorVehiclesAct1988.Rules.R1
import IndiaLaw.Acts.Rules.MotorVehiclesAct1988.Rules.R2
import IndiaLaw.Acts.Rules.MotorVehiclesAct1988.Rules.R3
import IndiaLaw.Acts.Rules.MotorVehiclesAct1988.Rules.R4
import IndiaLaw.Acts.Rules.MotorVehiclesAct1988.Rules.R5
import IndiaLaw.Acts.Rules.MotorVehiclesAct1988.Rules.R6

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.MotorVehiclesAct1988

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3 ++ rulesR4 ++ rulesR5 ++ rulesR6

theorem rule_phrases : all.length = 1355 := by decide +kernel

theorem count_power : count all .power = 336 := by decide +kernel
theorem count_duty : count all .duty = 700 := by decide +kernel
theorem count_prohibition : count all .prohibition = 142 := by decide +kernel
theorem count_right : count all .right = 7 := by decide +kernel
theorem count_definition : count all .definition = 118 := by decide +kernel
theorem count_establishes : count all .establishes = 5 := by decide +kernel
theorem count_saving : count all .saving = 4 := by decide +kernel
theorem count_penalty : count all .penalty = 43 := by decide +kernel

theorem powers_governmentOfTheState : powersOf all .governmentOfTheState = 56 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 54 := by decide +kernel
theorem powers_person : powersOf all .person = 28 := by decide +kernel
theorem powers_state : powersOf all .state = 22 := by decide +kernel
theorem powers_court : powersOf all .court = 8 := by decide +kernel
theorem powers_policeOfficer : powersOf all .policeOfficer = 5 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 123 := by decide +kernel

end IndiaLaw.Acts.Rules.MotorVehiclesAct1988
