import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalCoOperativeDevelopmentCorporationAct1962
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(a)(i)", "(a)(ii)", "(a)(iii)", "(a)(iv)", "(a)(v)", "(a)(vi)", "(aa)", "(ab)", "(aba)", "(b)", "(c)", "(d)", "(da)", "(da)(i)", "(da)(ii)", "(da)(iii)", "(da)(iv)", "(da)(v)", "(da)(vi)", "(da)(vii)", "(da)(viii)", "(db)", "(dba)", "(dbb)", "(dc)", "(dd)", "(e)", "(ea)", "(f)", "(g)", "(ga)", "(h)", "(ha)", "(ha)(i)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)", "(4)(i)", "(4)(ii)", "(4)(iii)", "(4)(iv)", "(4)(v)", "(4)(vi)", "(4)(vii)", "(4)(viii)", "(4)(ix)", "(4)(x)", "(4)(xi)", "(4)(xii)", "(4)(xiii)", "(4)(xiv)", "(4)(xv)", "(4)(xvi)", "(4)(xvii)", "(5)", "(6)", "(7)"]),
    ("4", ["", "(i)"]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("7", ["(1)", "(3)"]),
    ("8", ["(1)", "(2)", "(3)", "(3)(a)", "(4)"]),
    ("9", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(3)"]),
    ("10", ["(1)", "(1)(i)", "(1)(ii)", "(1)(iii)", "(1)(iv)", "(1)(v)", "(1)(vi)", "(1)(vii)", "(1)(viii)", "(2)", "(3)", "(4)", "(5)"]),
    ("11", [""]),
    ("12", ["", "(a)", "(b)"]),
    ("12A", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("12B", ["(1)", "(2)"]),
    ("13", ["(1)", "(1)(a)", "(1)(b)", "(1)(bb)", "(1)(bbb)", "(1)(ba)", "(1)(c)", "(2)", "(2)(a)", "(2)(b)", "(3)"]),
    ("14", ["(1)", "(2)", "(3)"]),
    ("15", [""]),
    ("16", ["(1)", "(2)"]),
    ("17", ["(1)", "(2)", "(3)", "(4)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("22", ["(1)", "(2)", "(2)(d)", "(2)(e)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(3)"]),
    ("23", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("24", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)"])]


/-- National Co Operative Development Corporation Act, 1962: every section's subdivision paths. Source: India Code the-national-co-operative-development-corporation-act-1962. -/
def index : ActIndex := {
  id := "national-co-operative-development-corporation-act-1962", title := "National Co Operative Development Corporation Act, 1962",
  sections := s1}

theorem section_count : index.sections.length = 26 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["7"] := by decide +kernel

end IndiaLaw.Corpus.A.NationalCoOperativeDevelopmentCorporationAct1962
