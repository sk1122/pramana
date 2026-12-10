import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DowryProhibitionAct1961
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(a)(i)", "(a)#2", "(a)(i)#2", "(a)#3", "(b)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("4", [""]),
    ("4A", ["", "(a)"]),
    ("5", [""]),
    ("6", ["(1)", "(1)(a)", "(2)", "(3)", "(3)(a)", "(3A)", "(4)", "(1)#2", "(1)(a)#2", "(1)(b)", "(1)(b)(i)", "(1)(c)", "(2)#2", "(3)#2", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)"]),
    ("8", ["(1)", "(1)(a)", "(1)(a)(i)"]),
    ("8B", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)", "(4)"]),
    ("9", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("10", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"])]


/-- Dowry Prohibition Act, 1961: every section's subdivision paths. Source: India Code the-dowry-prohibition-act-1961. -/
def index : ActIndex := {
  id := "dowry-prohibition-act-1961", title := "Dowry Prohibition Act, 1961",
  sections := s1}

theorem section_count : index.sections.length = 11 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DowryProhibitionAct1961
