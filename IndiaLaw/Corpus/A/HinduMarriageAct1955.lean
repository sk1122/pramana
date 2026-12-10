import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.HinduMarriageAct1955
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(1)(a)", "(1)(a)#2", "(1)(b)", "(2)", "(3)"]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(f)(i)", "(f)(ii)", "(g)", "(g)(i)", "(g)(i)#2", "(g)(ii)", "(g)(iii)"]),
    ("4", ["", "(a)", "(b)"]),
    ("5", ["", "(i)", "(ii)", "(ii)(a)", "(iii)", "(iv)", "(v)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)"]),
    ("11", [""]),
    ("12", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(b)", "(2)(b)(i)", "(2)(b)(ii)"]),
    ("13", ["(1)", "(1)(i)", "(1)(i)(a)", "(1)(i)(b)", "(1A)", "(1A)(i)", "(2)", "(2)(i)", "(2)(iv)", "(2)(a)"]),
    ("13A", [""]),
    ("13B", ["(1)", "(2)"]),
    ("14", ["(1)", "(2)"]),
    ("15", [""]),
    ("16", ["(1)", "(2)", "(3)"]),
    ("17", [""]),
    ("18", ["", "(a)"]),
    ("19", ["", "(i)"]),
    ("20", ["(1)", "(2)"]),
    ("21", [""]),
    ("21A", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(b)", "(3)"]),
    ("21B", ["(1)", "(2)", "(3)"]),
    ("21C", [""]),
    ("22", ["(1)", "(2)"]),
    ("23", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("23A", [""]),
    ("24", [""]),
    ("25", ["(1)", "(2)", "(3)"]),
    ("26", [""]),
    ("27", [""]),
    ("28", ["(1)", "(2)", "(3)", "(4)"]),
    ("28A", [""]),
    ("29", ["(1)", "(2)", "(3)", "(4)"])]


/-- Hindu Marriage Act, 1955: every section's subdivision paths. Source: India Code the-hindu-marriage-act-1955. -/
def index : ActIndex := {
  id := "hindu-marriage-act-1955", title := "Hindu Marriage Act, 1955",
  sections := s1}

theorem section_count : index.sections.length = 36 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.HinduMarriageAct1955
