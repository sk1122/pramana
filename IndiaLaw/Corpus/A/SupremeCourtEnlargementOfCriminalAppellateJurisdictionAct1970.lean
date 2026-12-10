import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SupremeCourtEnlargementOfCriminalAppellateJurisdictionAct1970
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)"])]


/-- Supreme Court Enlargement of Criminal Appellate Jurisdiction Act, 1970: every section's subdivision paths. Source: India Code the-supreme-court-enlargement-of-criminal-appellate-jurisdiction-act-1970. -/
def index : ActIndex := {
  id := "supreme-court-enlargement-of-criminal-appellate-jurisdiction-act-1970", title := "Supreme Court Enlargement of Criminal Appellate Jurisdiction Act, 1970",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SupremeCourtEnlargementOfCriminalAppellateJurisdictionAct1970
