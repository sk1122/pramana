import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CalcuttaHighCourtExtensionOfJurisdictionAct1953
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", ["", "(i)"]),
    ("4", [""])]


/-- Calcutta High Court Extension of Jurisdiction Act, 1953: every section's subdivision paths. Source: India Code the-calcutta-high-court-extension-of-jurisdiction-act-1953. -/
def index : ActIndex := {
  id := "calcutta-high-court-extension-of-jurisdiction-act-1953", title := "Calcutta High Court Extension of Jurisdiction Act, 1953",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CalcuttaHighCourtExtensionOfJurisdictionAct1953
