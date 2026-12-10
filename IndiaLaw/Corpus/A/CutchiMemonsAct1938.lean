import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CutchiMemonsAct1938
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""])]


/-- Cutchi Memons Act, 1938: every section's subdivision paths. Source: India Code the-cutchi-memons-act-1938. -/
def index : ActIndex := {
  id := "cutchi-memons-act-1938", title := "Cutchi Memons Act, 1938",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CutchiMemonsAct1938
