import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.StageCarriagesAct1861
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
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
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("20A", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""])]


/-- Stage Carriages Act, 1861: every section's subdivision paths. Source: India Code the-stage-carriages-act-1861. -/
def index : ActIndex := {
  id := "stage-carriages-act-1861", title := "Stage Carriages Act, 1861",
  sections := s1}

theorem section_count : index.sections.length = 24 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.StageCarriagesAct1861
