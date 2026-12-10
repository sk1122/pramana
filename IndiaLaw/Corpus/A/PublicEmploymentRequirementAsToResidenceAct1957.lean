import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PublicEmploymentRequirementAsToResidenceAct1957
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(aa)", "(2)(b)"]),
    ("4", [""]),
    ("5", [""])]


/-- Public Employment Requirement As to Residence Act, 1957: every section's subdivision paths. Source: India Code the-public-employment-requirement-as-to-residence-act-1957. -/
def index : ActIndex := {
  id := "public-employment-requirement-as-to-residence-act-1957", title := "Public Employment Requirement As to Residence Act, 1957",
  sections := s1}

theorem section_count : index.sections.length = 5 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PublicEmploymentRequirementAsToResidenceAct1957
