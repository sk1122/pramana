import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CollectionOfStatisticsAct2008
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(b)(i)", "(c)", "(d)", "(da)", "(f)", "(g)", "(h)", "(i)"]),
    ("3", ["", "(a)"]),
    ("3A", ["(1)", "(2)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("5", ["", "(a)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(5)"]),
    ("10", ["", "(a)", "(b)", "(c)"]),
    ("11", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)"]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["", "(a)"]),
    ("15", ["(1)", "(2)"]),
    ("15A", ["(1)", "(2)"]),
    ("15B", ["(1)", "(2)", "(3)", "(4)"]),
    ("15C", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", [""]),
    ("31", [""]),
    ("32", [""]),
    ("33", ["(1)", "(2)", "(2)(a)", "(2)(aa)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(da)", "(2)(db)", "(2)(dc)", "(2)(e)", "(3)"]),
    ("34", ["(1)", "(2)", "(3)", "(3)(i)", "(3)(ii)", "(3)(iii)", "(3)(iv)", "(3)(v)", "(3)(vi)"])]


/-- Collection of Statistics Act, 2008: every section's subdivision paths. Source: India Code the-collection-of-statistics-act-2008. -/
def index : ActIndex := {
  id := "collection-of-statistics-act-2008", title := "Collection of Statistics Act, 2008",
  sections := s1}

theorem section_count : index.sections.length = 27 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CollectionOfStatisticsAct2008
