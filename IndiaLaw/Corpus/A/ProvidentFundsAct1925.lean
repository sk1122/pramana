import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ProvidentFundsAct1925
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(d)", "(f)", "(f)(i)", "(g)"]),
    ("3", ["(1)"]),
    ("4", ["(1)", "(1)(i)", "(2)"]),
    ("5", ["(1)", "(1)(a)", "(3)"]),
    ("6", ["", "(a)"]),
    ("6A", ["(1)", "(1)(a)", "(1)(b)", "(1)(b)(i)", "(1)(b)(ii)", "(1)(c)", "(1)(d)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(5)", "(6)", "(6)(i)", "(6)(ii)", "(6)(iii)", "(8)", "(9)", "(10)"]),
    ("7", [""]),
    ("8", ["(1)", "(4)", "(4)(a)"]),
    ("9", [""])]


/-- Provident Funds Act, 1925: every section's subdivision paths. Source: India Code the-provident-funds-act-1925. -/
def index : ActIndex := {
  id := "provident-funds-act-1925", title := "Provident Funds Act, 1925",
  sections := s1}

theorem section_count : index.sections.length = 10 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["1", "5", "6A", "8"] := by decide +kernel

end IndiaLaw.Corpus.A.ProvidentFundsAct1925
