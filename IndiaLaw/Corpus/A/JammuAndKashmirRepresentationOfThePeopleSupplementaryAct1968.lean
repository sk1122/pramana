import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.JammuAndKashmirRepresentationOfThePeopleSupplementaryAct1968
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)"]),
    ("3", ["(1)", "(2)"])]


/-- Jammu and Kashmir Representation of the People Supplementary Act, 1968: every section's subdivision paths. Source: India Code the-jammu-and-kashmir-representation-of-the-people-supplementary-act-1968. -/
def index : ActIndex := {
  id := "jammu-and-kashmir-representation-of-the-people-supplementary-act-1968", title := "Jammu and Kashmir Representation of the People Supplementary Act, 1968",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.JammuAndKashmirRepresentationOfThePeopleSupplementaryAct1968
