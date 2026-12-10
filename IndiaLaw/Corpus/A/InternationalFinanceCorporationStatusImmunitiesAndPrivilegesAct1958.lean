import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.InternationalFinanceCorporationStatusImmunitiesAndPrivilegesAct1958
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", ["(1)", "(1)(a)", "(2)"]),
    ("4", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(i)#2", "(2)(ii)#2", "(2)(iii)#2", "(2)(i)#3", "(2)(i)#4"])]


/-- International Finance Corporation Status Immunities and Privileges Act, 1958: every section's subdivision paths. Source: India Code the-international-finance-corporation-status-immunities-and-privileges-act-1958. -/
def index : ActIndex := {
  id := "international-finance-corporation-status-immunities-and-privileges-act-1958", title := "International Finance Corporation Status Immunities and Privileges Act, 1958",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.InternationalFinanceCorporationStatusImmunitiesAndPrivilegesAct1958
