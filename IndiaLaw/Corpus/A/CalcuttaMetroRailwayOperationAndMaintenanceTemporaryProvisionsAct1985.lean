import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CalcuttaMetroRailwayOperationAndMaintenanceTemporaryProvisionsAct1985
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(d)(i)", "(1)(d)(ii)", "(1)(d)(iii)", "(1)(e)", "(2)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)"]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)"]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("11", ["(1)", "(2)", "(3)"]),
    ("12", [""]),
    ("13", ["(1)", "(1A)", "(1B)", "(1C)", "(2)"]),
    ("14", ["", "(a)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(2)(a)"]),
    ("17A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", ["(1)", "(2)"]),
    ("21", [""]),
    ("22", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)"]),
    ("22A", ["(1)", "(2)"]),
    ("23", ["(1)", "(2)", "(2)(i)", "(2)(iii)", "(2)(iii)(iv)"])]


/-- Calcutta Metro Railway Operation and Maintenance Temporary Provisions Act, 1985: every section's subdivision paths. Source: India Code the-calcutta-metro-railway-operation-and-maintenance-temporary-provisions-act-1985. -/
def index : ActIndex := {
  id := "calcutta-metro-railway-operation-and-maintenance-temporary-provisions-act-1985", title := "Calcutta Metro Railway Operation and Maintenance Temporary Provisions Act, 1985",
  sections := s1}

theorem section_count : index.sections.length = 25 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CalcuttaMetroRailwayOperationAndMaintenanceTemporaryProvisionsAct1985
