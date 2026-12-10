import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LegislativeAssemblyOfNagalandChangeInRepresentationAct1968
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""])]


/-- Legislative Assembly of Nagaland Change in Representation Act, 1968: every section's subdivision paths. Source: India Code the-legislative-assembly-of-nagaland-change-in-representation-act-1968. -/
def index : ActIndex := {
  id := "legislative-assembly-of-nagaland-change-in-representation-act-1968", title := "Legislative Assembly of Nagaland Change in Representation Act, 1968",
  sections := s1}

theorem section_count : index.sections.length = 5 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.LegislativeAssemblyOfNagalandChangeInRepresentationAct1968
