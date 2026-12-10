import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LeadersAndChiefWhipsOfRecognisedPartiesAndGroupsInParliamentFacilitiesAct1998
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(a)(i)", "(a)(ii)", "(b)", "(b)(i)", "(b)(ii)"]),
    ("3", ["", "(i)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["", "(i)", "(ii)"])]


/-- Leaders and Chief Whips of Recognised Parties and Groups in Parliament Facilities Act, 1998: every section's subdivision paths. Source: India Code the-leaders-and-chief-whips-of-recognised-parties-and-groups-in-parliament-facilities-act-1998. -/
def index : ActIndex := {
  id := "leaders-and-chief-whips-of-recognised-parties-and-groups-in-parliament-facilities-act-1998", title := "Leaders and Chief Whips of Recognised Parties and Groups in Parliament Facilities Act, 1998",
  sections := s1}

theorem section_count : index.sections.length = 5 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.LeadersAndChiefWhipsOfRecognisedPartiesAndGroupsInParliamentFacilitiesAct1998
