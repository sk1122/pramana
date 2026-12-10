import IndiaLaw.Acts.Rules.LimitedLiabilityPartnershipAct2008.Rules.R1
import IndiaLaw.Acts.Rules.LimitedLiabilityPartnershipAct2008.Rules.R2

/-! The rules of the Constitution, read by pattern (tools/rules.py). Every one is checked: its words stand in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/
namespace IndiaLaw.Acts.Rules.LimitedLiabilityPartnershipAct2008

def all : List Rule := rulesR1 ++ rulesR2

theorem rule_phrases : all.length = 458 := by decide +kernel

theorem count_power : count all .power = 113 := by decide +kernel
theorem count_duty : count all .duty = 227 := by decide +kernel
theorem count_prohibition : count all .prohibition = 37 := by decide +kernel
theorem count_right : count all .right = 4 := by decide +kernel
theorem count_definition : count all .definition = 38 := by decide +kernel
theorem count_establishes : count all .establishes = 6 := by decide +kernel
theorem count_saving : count all .saving = 4 := by decide +kernel
theorem count_penalty : count all .penalty = 29 := by decide +kernel

theorem powers_centralGovernment : powersOf all .centralGovernment = 24 := by decide +kernel
theorem powers_person : powersOf all .person = 11 := by decide +kernel
theorem powers_court : powersOf all .court = 10 := by decide +kernel
theorem powers_magistrate : powersOf all .magistrate = 1 := by decide +kernel
theorem powers_highCourt : powersOf all .highCourt = 1 := by decide +kernel

/-- Rules that name both who acts and whom it acts on. -/
theorem both_sides : ((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = 17 := by decide +kernel

end IndiaLaw.Acts.Rules.LimitedLiabilityPartnershipAct2008
