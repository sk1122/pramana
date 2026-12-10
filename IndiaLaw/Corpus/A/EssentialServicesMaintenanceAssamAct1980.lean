import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.EssentialServicesMaintenanceAssamAct1980
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(1)(b)", "(1)(b)(i)", "(1)(b)(ii)", "(1)(b)(iii)", "(1)(b)(iv)", "(1)(b)(v)", "(1)(bb)", "(1)(c)", "(1)(c)(i)", "(1)(c)(ii)", "(2)", "(3)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)"])]


/-- Essential Services Maintenance Assam Act, 1980: every section's subdivision paths. Source: India Code the-essential-services-maintenance-assam-act-1980. -/
def index : ActIndex := {
  id := "essential-services-maintenance-assam-act-1980", title := "Essential Services Maintenance Assam Act, 1980",
  sections := s1}

theorem section_count : index.sections.length = 11 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.EssentialServicesMaintenanceAssamAct1980
