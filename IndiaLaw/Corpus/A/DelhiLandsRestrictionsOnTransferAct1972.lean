import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DelhiLandsRestrictionsOnTransferAct1972
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(3)", "(3)(i)", "(3)(ii)", "(3)(iii)", "(4)", "(5)"]),
    ("6", ["(1)", "(2)", "(3)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(2)(a)"]),
    ("11", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"])]


/-- Delhi Lands Restrictions on Transfer Act, 1972: every section's subdivision paths. Source: India Code the-delhi-lands-restrictions-on-transfer-act-1972. -/
def index : ActIndex := {
  id := "delhi-lands-restrictions-on-transfer-act-1972", title := "Delhi Lands Restrictions on Transfer Act, 1972",
  sections := s1}

theorem section_count : index.sections.length = 11 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DelhiLandsRestrictionsOnTransferAct1972
