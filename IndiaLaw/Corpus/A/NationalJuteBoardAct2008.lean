import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalJuteBoardAct2008
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)"]),
    ("3", ["(1)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(d)", "(4)(e)", "(4)(e)(i)", "(4)(f)", "(4)(g)", "(4)(h)", "(4)(i)", "(4)(j)", "(4)(k)", "(4)(l)", "(4)(m)", "(4)(n)", "(4)(o)", "(4)(p)", "(4)(q)", "(4)(r)", "(4)(s)", "(4)(t)", "(5)", "(6)", "(7)", "(8)", "(9)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(2)(v)", "(2)(vi)", "(2)(vii)", "(2)(viii)", "(2)(ix)", "(2)(x)", "(2)(xi)", "(2)(xii)", "(2)(xiii)", "(2)(xiv)", "(2)(xv)", "(2)(xvi)", "(2)(xvi)(a)", "(2)(xvi)(b)", "(2)(xvi)(c)", "(2)(xvi)(d)", "(2)(xvi)(e)", "(2)(xvi)(f)", "(2)(xvii)", "(2)(xix)", "(2)(xix)(xx)", "(2)(xix)(xxi)", "(2)(xix)(xxii)", "(2)(xix)(xxiv)", "(2)(xix)(xxv)", "(3)", "(3)(a)", "(3)(b)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", [""]),
    ("11", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)"]),
    ("14", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(3)(a)", "(3)(b)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)"]),
    ("22", ["(1)", "(2)", "(2)(a)"]),
    ("23", [""]),
    ("24", ["(1)", "(2)"]),
    ("25", ["", "(a)", "(a)(i)", "(a)(ii)", "(a)(iii)", "(b)"]),
    ("26", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(2)(v)", "(2)(vi)", "(2)(vii)", "(2)(viii)", "(2)(ix)", "(2)(x)", "(2)(xi)"])]


/-- National Jute Board Act, 2008: every section's subdivision paths. Source: India Code the-national-jute-board-act-2008. -/
def index : ActIndex := {
  id := "national-jute-board-act-2008", title := "National Jute Board Act, 2008",
  sections := s1}

theorem section_count : index.sections.length = 26 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["3"] := by decide +kernel

end IndiaLaw.Corpus.A.NationalJuteBoardAct2008
