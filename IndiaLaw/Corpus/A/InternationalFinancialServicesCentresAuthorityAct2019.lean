import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(d)(i)", "(1)(d)(ii)", "(1)(d)(iii)", "(1)(d)(iv)", "(1)(d)(v)", "(1)(d)(i)#2", "(1)(d)(ii)#2", "(1)(d)(iii)#2", "(1)(d)(iv)#2", "(1)(d)(v)#2", "(1)(d)(vi)", "(1)(d)(vii)", "(1)(d)(viii)", "(1)(d)(ix)", "(1)(d)(x)", "(1)(d)(xi)", "(1)(d)(xii)", "(1)(d)(xiii)", "(1)(d)(xiv)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(2)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)"]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(b)(i)", "(1)(b)(ii)", "(1)(b)(iii)", "(1)(c)", "(2)", "(3)", "(4)"]),
    ("6", ["(1)", "(2)", "(3)", "(3)(a)", "(4)", "(4)(a)"]),
    ("7", ["", "(a)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)"]),
    ("9", ["", "(a)"]),
    ("10", [""]),
    ("11", ["(1)"]),
    ("12", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)"]),
    ("13", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(5)", "(6)", "(7)"]),
    ("14", [""]),
    ("15", ["(1)", "(1)(a)", "(2)", "(2)(a)"]),
    ("16", ["(1)", "(2)", "(3)", "(4)"]),
    ("17", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(4)"]),
    ("18", ["(1)", "(2)", "(3)"]),
    ("19", ["(1)", "(2)", "(3)"]),
    ("20", [""]),
    ("21", ["(1)", "(2)"]),
    ("22", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)"]),
    ("23", ["(1)", "(2)"]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)"]),
    ("28", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)"]),
    ("29", [""]),
    ("30", [""]),
    ("31", ["(1)", "(1)(a)", "(2)"]),
    ("32", ["(1)", "(2)"]),
    ("33", [""]),
    ("34", ["", "(a)", "(b)", "(a)#2", "(b)#2", "(a)#3", "(b)#3", "(a)#4", "(b)#4", "(a)#5", "(b)#5", "(a)#6", "(b)#6", "(a)#7", "(b)#7", "(a)#8", "(b)#8", "(a)#9", "(b)#9", "(a)#10", "(b)#10", "(a)#11", "(b)#11", "(a)#12", "(b)#12", "(a)#13", "(b)#13", "(a)#14", "(b)#14", "(a)#15", "(b)#15", "(c)", "(d)", "(e)"])]


/-- International Financial Services Centres Authority Act, 2019: every section's subdivision paths. Source: India Code the-international-financial-services-centres-authority-act-2019. -/
def index : ActIndex := {
  id := "international-financial-services-centres-authority-act-2019", title := "International Financial Services Centres Authority Act, 2019",
  sections := s1}

theorem section_count : index.sections.length = 34 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019
