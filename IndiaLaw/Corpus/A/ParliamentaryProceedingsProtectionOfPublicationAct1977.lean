import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ParliamentaryProceedingsProtectionOfPublicationAct1977
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", [""]),
    ("3", ["(1)", "(2)"]),
    ("4", [""])]


/-- Parliamentary Proceedings Protection of Publication Act, 1977: every section's subdivision paths. Source: India Code the-parliamentary-proceedings-protection-of-publication-act-1977. -/
def index : ActIndex := {
  id := "parliamentary-proceedings-protection-of-publication-act-1977", title := "Parliamentary Proceedings Protection of Publication Act, 1977",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ParliamentaryProceedingsProtectionOfPublicationAct1977
