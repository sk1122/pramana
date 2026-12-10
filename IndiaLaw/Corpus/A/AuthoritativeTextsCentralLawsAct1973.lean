import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AuthoritativeTextsCentralLawsAct1973
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)"]),
    ("3", ["(1)", "(2)"])]


/-- Authoritative Texts Central Laws Act, 1973: every section's subdivision paths. Source: India Code the-authoritative-texts-central-laws-act-1973. -/
def index : ActIndex := {
  id := "authoritative-texts-central-laws-act-1973", title := "Authoritative Texts Central Laws Act, 1973",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AuthoritativeTextsCentralLawsAct1973
