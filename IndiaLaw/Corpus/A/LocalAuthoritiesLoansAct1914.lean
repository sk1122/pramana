import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LocalAuthoritiesLoansAct1914
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", [""]),
    ("3", ["(1)", "(1)(i)", "(2)", "(2)(a)"]),
    ("4", ["(1)", "(1)(i)", "(1)(ii)", "(1)(iii)", "(1)(iv)", "(1)(v)", "(1)(viii)", "(1)(viii)(ix)", "(1)(viii)(x)", "(1)(viii)(xi)", "(1)(viii)(xii)", "(1)(viii)(xiii)", "(1)(viii)(xiv)", "(1)(viii)(xv)", "(3)", "(4)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", ["", "(a)"]),
    ("8", [""])]


/-- Local Authorities Loans Act, 1914: every section's subdivision paths. Source: India Code the-local-authorities-loans-act-1914. -/
def index : ActIndex := {
  id := "local-authorities-loans-act-1914", title := "Local Authorities Loans Act, 1914",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["4"] := by decide +kernel

end IndiaLaw.Corpus.A.LocalAuthoritiesLoansAct1914
