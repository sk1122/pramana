import IndiaLaw.Acts.Rules.AssamRiflesAct2006.Rules.R1
import IndiaLaw.Acts.Rules.AssamRiflesAct2006.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.AssamRiflesAct2006

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 434 := by decide +kernel

theorem count_power : count all .power = 143 := by decide +kernel
theorem count_duty : count all .duty = 215 := by decide +kernel
theorem count_prohibition : count all .prohibition = 30 := by decide +kernel
theorem count_right : count all .right = 0 := by decide +kernel
theorem count_definition : count all .definition = 37 := by decide +kernel
theorem count_establishes : count all .establishes = 5 := by decide +kernel
theorem count_saving : count all .saving = 0 := by decide +kernel
theorem count_penalty : count all .penalty = 4 := by decide +kernel

theorem powers_court : powersOf all .court = 34 := by decide +kernel
theorem powers_person : powersOf all .person = 24 := by decide +kernel
theorem powers_centralGovernment : powersOf all .centralGovernment = 16 := by decide +kernel
theorem powers_witness : powersOf all .witness = 2 := by decide +kernel
theorem powers_policeOfficer : powersOf all .policeOfficer = 1 := by decide +kernel
theorem powers_accused : powersOf all .accused = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 87 := by decide +kernel

end IndiaLaw.Acts.Rules.AssamRiflesAct2006
