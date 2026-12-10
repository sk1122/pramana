import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.InterStateCorporationsAct1957
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(3)", "(4)", "(5)"]),
    ("5", [""])]


/-- Inter State Corporations Act, 1957: every section's subdivision paths. Source: India Code the-inter-state-corporations-act-1957. -/
def index : ActIndex := {
  id := "inter-state-corporations-act-1957", title := "Inter State Corporations Act, 1957",
  sections := s1}

theorem section_count : index.sections.length = 5 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.InterStateCorporationsAct1957
