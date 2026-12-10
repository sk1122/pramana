import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.TextilesCommitteeAct1963
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(ba)", "(ca)", "(d)", "(da)", "(db)", "(e)", "(f)", "(g)", "(g)(i)", "(h)"]),
    ("3", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)"]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(d)", "(2)(da)", "(2)(e)", "(2)(e)(i)", "(2)(e)(ii)", "(2)(e)(iii)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(i)(ii)", "(2)(i)(i)", "(2)(j)", "(3)"]),
    ("5", [""]),
    ("5A", [""]),
    ("5B", [""]),
    ("5C", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(7)(a)", "(7)(b)", "(7)(c)", "(7)(d)", "(7)(e)", "(7)(f)", "(8)"]),
    ("5E", [""]),
    ("5F", [""]),
    ("6", [""]),
    ("7", ["(1)", "(1)(a)", "(1)(aa)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)", "(2)(a)", "(2)(b)", "(3)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)", "(3)", "(3)(a)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("12", ["(1)", "(1)(a)", "(2)"]),
    ("13", ["(1)", "(2)", "(3)", "(4)"]),
    ("14", [""]),
    ("15", ["", "(a)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(a)(ii)", "(3)"]),
    ("17A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("18", ["(1)", "(2)", "(2)(a)"]),
    ("19", [""]),
    ("20", [""]),
    ("21", [""]),
    ("22", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(da)", "(2)(db)", "(2)(dc)", "(2)(e)", "(2)(ea)", "(2)(eb)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(3)"]),
    ("23", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)"]),
    ("24", ["(1)", "(2)", "(2)(a)", "(2)(b)"])]


/-- Textiles Committee Act, 1963: every section's subdivision paths. Source: India Code the-textiles-committee-act-1963. -/
def index : ActIndex := {
  id := "textiles-committee-act-1963", title := "Textiles Committee Act, 1963",
  sections := s1}

theorem section_count : index.sections.length = 30 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.TextilesCommitteeAct1963
