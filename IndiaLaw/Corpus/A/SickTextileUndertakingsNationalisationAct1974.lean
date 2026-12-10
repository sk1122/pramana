import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SickTextileUndertakingsNationalisationAct1974
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(b)(i)", "(1)(b)(ii)", "(1)(b)(iii)", "(1)(b)(iv)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(n)", "(1)(o)", "(2)", "(3)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)"]),
    ("5", ["(1)", "(2)", "(2)(a)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(a)(ii)", "(2)", "(3)", "(4)"]),
    ("11", [""]),
    ("11A", [""]),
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
    ("23", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)", "(5)(d)", "(6)", "(7)"]),
    ("24", [""]),
    ("25", ["(1)", "(2)", "(3)", "(4)"]),
    ("26", [""]),
    ("27", ["(1)", "(2)"]),
    ("28", ["", "(a)"]),
    ("29", [""]),
    ("30", ["(1)", "(2)"]),
    ("31", ["(1)", "(2)"]),
    ("32", ["", "(a)"]),
    ("33", ["(1)", "(2)", "(2)(a)"]),
    ("34", [""]),
    ("35", [""]),
    ("36", ["(1)", "(2)"]),
    ("37", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("38", [""]),
    ("39", [""]),
    ("40", ["(1)", "(2)"]),
    ("41", ["", "(a)", "(b)", "(c)", "(d)", "(a)#2", "(a)#3", "(a)#4"])]


/-- Sick Textile Undertakings Nationalisation Act, 1974: every section's subdivision paths. Source: India Code the-sick-textile-undertakings-nationalisation-act-1974. -/
def index : ActIndex := {
  id := "sick-textile-undertakings-nationalisation-act-1974", title := "Sick Textile Undertakings Nationalisation Act, 1974",
  sections := s1}

theorem section_count : index.sections.length = 42 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SickTextileUndertakingsNationalisationAct1974
