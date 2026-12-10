import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.InternationalDevelopmentAssociationStatusImmunitiesAndPrivilegesAct1960
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", ["(1)", "(1)(a)", "(2)"]),
    ("4", [""]),
    ("5", ["", "(i)", "(ii)", "(iii)", "(ii)#2", "(ii)(iii)"])]


/-- International Development Association Status Immunities and Privileges Act, 1960: every section's subdivision paths. Source: India Code the-international-development-association-status-immunities-and-privileges-act-1960. -/
def index : ActIndex := {
  id := "international-development-association-status-immunities-and-privileges-act-1960", title := "International Development Association Status Immunities and Privileges Act, 1960",
  sections := s1}

theorem section_count : index.sections.length = 5 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.InternationalDevelopmentAssociationStatusImmunitiesAndPrivilegesAct1960
