import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.KeralaAlterationOfNameAct2026
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)"]),
    ("9", [""]),
    ("10", [""])]


/-- Kerala Alteration of Name Act, 2026: every section's subdivision paths. Source: India Code the-kerala-alteration-of-name-act-2026. -/
def index : ActIndex := {
  id := "kerala-alteration-of-name-act-2026", title := "Kerala Alteration of Name Act, 2026",
  sections := s1}

theorem section_count : index.sections.length = 9 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.KeralaAlterationOfNameAct2026
