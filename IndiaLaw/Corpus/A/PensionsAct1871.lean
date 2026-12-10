import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PensionsAct1871
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("12A", ["", "(a)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["", "(a)", "(b)"]),
    ("16", [""])]


/-- Pensions Act, 1871: every section's subdivision paths. Source: India Code the-pensions-act-1871. -/
def index : ActIndex := {
  id := "pensions-act-1871", title := "Pensions Act, 1871",
  sections := s1}

theorem section_count : index.sections.length = 16 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PensionsAct1871
