import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MaintenanceOrdersEnforcementAct1921
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", [""]),
    ("3", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("7", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("8", [""]),
    ("9", ["(1)", "(2)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(2)"])]


/-- Maintenance Orders Enforcement Act, 1921: every section's subdivision paths. Source: India Code the-maintenance-orders-enforcement-act-1921. -/
def index : ActIndex := {
  id := "maintenance-orders-enforcement-act-1921", title := "Maintenance Orders Enforcement Act, 1921",
  sections := s1}

theorem section_count : index.sections.length = 12 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MaintenanceOrdersEnforcementAct1921
