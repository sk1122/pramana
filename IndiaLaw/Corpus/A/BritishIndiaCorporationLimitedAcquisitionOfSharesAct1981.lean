import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BritishIndiaCorporationLimitedAcquisitionOfSharesAct1981
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(f)(i)", "(f)(ii)", "(f)(iii)", "(f)(iv)", "(f)(v)", "(f)(vi)", "(f)(vii)", "(f)(viii)", "(g)", "(g)(i)", "(h)", "(i)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)", "(4)(a)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)"]),
    ("7", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("8", ["(1)", "(2)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)", "(5)(d)", "(6)", "(7)"]),
    ("11", ["(1)", "(2)"]),
    ("12", [""]),
    ("13", ["", "(a)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("19", [""]),
    ("20", ["(1)", "(2)"]),
    ("21", ["(1)", "(2)"])]


/-- British India Corporation Limited Acquisition of Shares Act, 1981: every section's subdivision paths. Source: India Code the-british-india-corporation-limited-acquisition-of-shares-act-1981. -/
def index : ActIndex := {
  id := "british-india-corporation-limited-acquisition-of-shares-act-1981", title := "British India Corporation Limited Acquisition of Shares Act, 1981",
  sections := s1}

theorem section_count : index.sections.length = 19 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BritishIndiaCorporationLimitedAcquisitionOfSharesAct1981
