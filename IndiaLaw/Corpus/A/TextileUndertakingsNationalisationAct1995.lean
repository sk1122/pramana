import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.TextileUndertakingsNationalisationAct1995
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(b)(i)", "(1)(b)(ii)", "(1)(b)(iii)", "(1)(b)(iv)", "(1)(b)(v)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(2)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("5", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)"]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(3)", "(4)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["(1)", "(2)", "(3)", "(4)"]),
    ("15", ["(1)", "(2)"]),
    ("16", [""]),
    ("17", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)"]),
    ("18", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("19", ["(1)", "(2)", "(3)"]),
    ("20", [""]),
    ("21", ["", "(a)", "(b)", "(c)"]),
    ("22", ["(1)", "(2)"]),
    ("23", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)", "(6)", "(7)"]),
    ("24", [""]),
    ("25", ["(1)", "(2)", "(3)", "(4)"]),
    ("26", [""]),
    ("27", ["(1)", "(2)"]),
    ("28", ["", "(a)"]),
    ("29", [""]),
    ("30", ["(1)", "(2)"]),
    ("31", ["", "(a)"]),
    ("32", ["(1)", "(2)", "(2)(a)"]),
    ("33", [""]),
    ("34", [""]),
    ("35", ["(1)", "(2)"]),
    ("36", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("37", ["(1)", "(2)"]),
    ("38", ["(1)", "(2)", "(2)(a)", "(2)(a)#2", "(2)(a)#3"])]


/-- Textile Undertakings Nationalisation Act, 1995: every section's subdivision paths. Source: India Code the-textile-undertakings-nationalisation-act-1995. -/
def index : ActIndex := {
  id := "textile-undertakings-nationalisation-act-1995", title := "Textile Undertakings Nationalisation Act, 1995",
  sections := s1}

theorem section_count : index.sections.length = 38 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.TextileUndertakingsNationalisationAct1995
