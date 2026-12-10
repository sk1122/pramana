import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SikhGurdwarasSupplementaryAct1925
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", [""]),
    ("3", [""])]


/-- Sikh Gurdwaras Supplementary Act, 1925: every section's subdivision paths. Source: India Code the-sikh-gurdwaras-supplementary-act-1925. -/
def index : ActIndex := {
  id := "sikh-gurdwaras-supplementary-act-1925", title := "Sikh Gurdwaras Supplementary Act, 1925",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SikhGurdwarasSupplementaryAct1925
