import IndiaLaw.Acts.Rules.ReserveBankOfIndiaAct1934.Rules.R1
import IndiaLaw.Acts.Rules.ReserveBankOfIndiaAct1934.Rules.R2
import IndiaLaw.Acts.Rules.ReserveBankOfIndiaAct1934.Rules.R3

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.ReserveBankOfIndiaAct1934

def all : List Rule := rulesR1 ++ rulesR2 ++ rulesR3

theorem rule_phrases : all.length = 578 := by decide +kernel

theorem count_power : count all .power = 120 := by decide +kernel
theorem count_duty : count all .duty = 284 := by decide +kernel
theorem count_prohibition : count all .prohibition = 69 := by decide +kernel
theorem count_right : count all .right = 4 := by decide +kernel
theorem count_definition : count all .definition = 75 := by decide +kernel
theorem count_establishes : count all .establishes = 4 := by decide +kernel
theorem count_saving : count all .saving = 4 := by decide +kernel
theorem count_penalty : count all .penalty = 18 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 15 := by decide +kernel
theorem powers_person : powersOf all .person = 4 := by decide +kernel
theorem powers_governor : powersOf all .governor = 3 := by decide +kernel
theorem powers_administrator : powersOf all .administrator = 2 := by decide +kernel
theorem powers_court : powersOf all .court = 2 := by decide +kernel
theorem powers_magistrate : powersOf all .magistrate = 2 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 23 := by decide +kernel

end IndiaLaw.Acts.Rules.ReserveBankOfIndiaAct1934
