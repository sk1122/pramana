import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LokSahayakSenaAct1956
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(1)(i)", "(1)(i)(a)", "(1)(i)(b)", "(1)(i)(c)", "(1)(i)(d)", "(1)(i)(e)", "(1)(i)(f)", "(2)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(3)"])]


/-- Lok Sahayak Sena Act, 1956: every section's subdivision paths. Source: India Code the-lok-sahayak-sena-act-1956. -/
def index : ActIndex := {
  id := "lok-sahayak-sena-act-1956", title := "Lok Sahayak Sena Act, 1956",
  sections := s1}

theorem section_count : index.sections.length = 11 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.LokSahayakSenaAct1956
