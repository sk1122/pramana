import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SaarcConventionSuppressionOfTerrorismAct1993
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", [""]),
    ("6", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)"]),
    ("9", ["(a)", "(b)", "(c)", "(d)"])]


/-- Saarc Convention Suppression of Terrorism Act, 1993: every section's subdivision paths. Source: India Code the-saarc-convention-suppression-of-terrorism-act-1993. -/
def index : ActIndex := {
  id := "saarc-convention-suppression-of-terrorism-act-1993", title := "Saarc Convention Suppression of Terrorism Act, 1993",
  sections := s1}

theorem section_count : index.sections.length = 9 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SaarcConventionSuppressionOfTerrorismAct1993
