import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RightOfChildrenToFreeAndCompulsoryEducationAct2009
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("2", ["", "(a)", "(a)(i)", "(a)(ii)", "(b)", "(c)", "(d)", "(e)", "(ee)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(n)(i)", "(n)(ii)", "(n)(iii)", "(o)", "(p)", "(q)"]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(3)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(6)(a)", "(6)(b)", "(6)(c)"]),
    ("8", ["", "(a)", "(a)(i)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)"]),
    ("9", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("14", ["(1)", "(2)"]),
    ("15", [""]),
    ("16", ["(1)", "(2)", "(3)", "(4)"]),
    ("17", ["(1)", "(2)"]),
    ("18", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("19", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(a)#2", "(2)(a)(i)"]),
    ("22", ["(1)", "(2)"]),
    ("23", ["(1)", "(2)", "(3)"]),
    ("24", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(3)"]),
    ("25", ["(1)", "(2)"]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)"]),
    ("30", ["(1)", "(2)"]),
    ("31", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)"]),
    ("32", ["(1)", "(2)", "(3)", "(4)"]),
    ("33", ["(1)", "(2)", "(3)"]),
    ("34", ["(1)", "(2)", "(3)"]),
    ("35", ["(1)", "(2)", "(3)"]),
    ("36", [""]),
    ("37", [""]),
    ("38", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(fa)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)", "(2)(p)", "(2)(q)", "(2)(r)", "(3)", "(4)"]),
    ("39", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(a)(ii)", "(2)(a)(iii)", "(2)#2", "(3)", "(3)(i)", "(3)(ii)", "(3)(i)#2", "(3)(ii)#2", "(3)(iii)", "(3)(iv)", "(3)(vi)", "(3)(vi)(vii)", "(3)(vi)(iii)", "(3)(vi)(iv)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)"])]


/-- Right of Children to Free and Compulsory Education Act, 2009: every section's subdivision paths. Source: India Code the-right-of-children-to-free-and-compulsory-education-act-2009. -/
def index : ActIndex := {
  id := "right-of-children-to-free-and-compulsory-education-act-2009", title := "Right of Children to Free and Compulsory Education Act, 2009",
  sections := s1}

theorem section_count : index.sections.length = 39 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RightOfChildrenToFreeAndCompulsoryEducationAct2009
