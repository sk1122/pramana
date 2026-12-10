import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ReadjustmentOfRepresentationOfScheduledTribesInAssemblyConstituenciesOfTheStateOfGoaAct2025
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)"]),
    ("4", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)"]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("7", ["(1)", "(1)(a)", "(2)"]),
    ("8", ["(1)", "(2)"])]


/-- Readjustment of Representation of Scheduled Tribes in Assembly Constituencies of the State of Goa Act, 2025: every section's subdivision paths. Source: India Code the-readjustment-of-representation-of-scheduled-tribes-in-assembly-constituencies-of-the-state-of-goa-act-2025. -/
def index : ActIndex := {
  id := "readjustment-of-representation-of-scheduled-tribes-in-assembly-constituencies-of-the-state-of-goa-act-2025", title := "Readjustment of Representation of Scheduled Tribes in Assembly Constituencies of the State of Goa Act, 2025",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ReadjustmentOfRepresentationOfScheduledTribesInAssemblyConstituenciesOfTheStateOfGoaAct2025
