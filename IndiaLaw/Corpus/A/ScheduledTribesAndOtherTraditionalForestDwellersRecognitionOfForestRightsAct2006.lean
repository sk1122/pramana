import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ScheduledTribesAndOtherTraditionalForestDwellersRecognitionOfForestRightsAct2006
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(p)", "(p)(i)", "(q)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(l)(i)"]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)"]),
    ("5", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)"]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)", "(3)(i)", "(3)(ii)", "(3)(iii)", "(3)(iv)"])]


/-- Scheduled Tribes and Other Traditional Forest Dwellers Recognition of Forest Rights Act, 2006: every section's subdivision paths. Source: India Code the-scheduled-tribes-and-other-traditional-forest-dwellers-recognition-of-forest-rights-act-2006. -/
def index : ActIndex := {
  id := "scheduled-tribes-and-other-traditional-forest-dwellers-recognition-of-forest-rights-act-2006", title := "Scheduled Tribes and Other Traditional Forest Dwellers Recognition of Forest Rights Act, 2006",
  sections := s1}

theorem section_count : index.sections.length = 14 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ScheduledTribesAndOtherTraditionalForestDwellersRecognitionOfForestRightsAct2006
