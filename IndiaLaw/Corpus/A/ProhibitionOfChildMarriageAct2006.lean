import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ProhibitionOfChildMarriageAct2006
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(2)(a)"]),
    ("12", ["", "(a)"]),
    ("13", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)", "(10)", "(10)(a)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)", "(4)", "(5)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["(1)", "(2)"]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(i)#2"])]


/-- Prohibition of Child Marriage Act, 2006: every section's subdivision paths. Source: India Code the-prohibition-of-child-marriage-act-2006. -/
def index : ActIndex := {
  id := "prohibition-of-child-marriage-act-2006", title := "Prohibition of Child Marriage Act, 2006",
  sections := s1}

theorem section_count : index.sections.length = 21 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ProhibitionOfChildMarriageAct2006
