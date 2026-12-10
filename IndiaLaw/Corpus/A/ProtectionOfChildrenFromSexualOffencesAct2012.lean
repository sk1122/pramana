import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ProtectionOfChildrenFromSexualOffencesAct2012
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(da)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(2)"]),
    ("3", ["", "(a)"]),
    ("4", ["(1)", "(2)", "(3)"]),
    ("5", ["(a)", "(a)(i)", "(a)(i)#2", "(a)(i)#3", "(a)(ii)", "(a)(iii)", "(a)(iv)"]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(a)", "(a)(i)", "(a)(i)#2", "(a)(i)#3", "(a)(v)"]),
    ("10", [""]),
    ("11", ["", "(i)"]),
    ("12", [""]),
    ("13", ["", "(a)", "(b)", "(c)"]),
    ("14", ["(1)", "(2)"]),
    ("15", ["(1)", "(2)", "(3)"]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(3)"]),
    ("22", ["(1)", "(2)", "(3)"]),
    ("23", ["(1)", "(2)", "(3)", "(4)"]),
    ("24", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("25", ["(1)", "(2)"]),
    ("26", ["(1)", "(2)", "(3)", "(4)"]),
    ("27", ["(1)", "(2)", "(3)", "(4)"]),
    ("28", ["(1)", "(2)", "(3)"]),
    ("29", [""]),
    ("30", ["(1)", "(2)"]),
    ("31", [""]),
    ("32", ["(1)", "(2)", "(3)"]),
    ("33", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)"]),
    ("34", ["(1)", "(2)", "(3)"]),
    ("35", ["(1)", "(2)"]),
    ("36", ["(1)", "(2)"]),
    ("37", [""]),
    ("38", ["(1)", "(2)"]),
    ("39", [""]),
    ("40", [""]),
    ("42", [""]),
    ("42A", [""]),
    ("43", ["", "(a)", "(b)"]),
    ("44", ["(1)", "(2)", "(3)"]),
    ("45", ["(1)", "(2)", "(2)(a)", "(2)(aa)", "(2)(ab)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)"]),
    ("46", ["(1)", "(2)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)", "(2)(p)", "(2)(q)", "(2)(r)", "(2)(b)#2"])]


/-- Protection of Children From Sexual Offences Act, 2012: every section's subdivision paths. Source: India Code the-protection-of-children-from-sexual-offences-act-2012. -/
def index : ActIndex := {
  id := "protection-of-children-from-sexual-offences-act-2012", title := "Protection of Children From Sexual Offences Act, 2012",
  sections := s1}

theorem section_count : index.sections.length = 46 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ProtectionOfChildrenFromSexualOffencesAct2012
