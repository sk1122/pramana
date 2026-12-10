import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.StateAssociatedBanksMiscellaneousProvisionsAct1962
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)"])]


/-- State Associated Banks Miscellaneous Provisions Act, 1962: every section's subdivision paths. Source: India Code the-state-associated-banks-miscellaneous-provisions-act-1962. -/
def index : ActIndex := {
  id := "state-associated-banks-miscellaneous-provisions-act-1962", title := "State Associated Banks Miscellaneous Provisions Act, 1962",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.StateAssociatedBanksMiscellaneousProvisionsAct1962
