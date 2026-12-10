import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PostOfficeCashCertificatesAct1917
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["(1)", "(2)"]),
    ("3", ["(1)", "(2)"])]


/-- Post Office Cash Certificates Act, 1917: every section's subdivision paths. Source: India Code the-post-office-cash-certificates-act-1917. -/
def index : ActIndex := {
  id := "post-office-cash-certificates-act-1917", title := "Post Office Cash Certificates Act, 1917",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PostOfficeCashCertificatesAct1917
