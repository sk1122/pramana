import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LiveStockImportationAct1898
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", ["", "(a)"]),
    ("3", ["(1)", "(2)"]),
    ("3A", [""]),
    ("3B", [""]),
    ("4", [""]),
    ("5", [""])]


/-- Live Stock Importation Act, 1898: every section's subdivision paths. Source: India Code the-live-stock-importation-act-1898. -/
def index : ActIndex := {
  id := "live-stock-importation-act-1898", title := "Live Stock Importation Act, 1898",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.LiveStockImportationAct1898
