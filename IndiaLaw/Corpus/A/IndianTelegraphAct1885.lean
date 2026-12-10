import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndianTelegraphAct1885
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(3)"]),
    ("2", [""]),
    ("3", ["", "(1)", "(1A)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("4", ["(1)", "(1)(a)", "(2)", "(3)", "(3)(a)", "(4)", "(5)", "(6)", "(7)"]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("6A", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)"]),
    ("7", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(e)", "(2)(ee)", "(2)(eea)", "(2)(eeb)", "(2)(f)", "(2)(f)(i)", "(2)(f)(ii)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(a)#2", "(2)(j)", "(2)(jj)", "(2)(k)", "(3)", "(3)(i)", "(3)(ii)", "(4)", "(4)(a)", "(5)"]),
    ("7A", [""]),
    ("7B", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", [""]),
    ("9A", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"]),
    ("9B", [""]),
    ("9C", [""]),
    ("9D", ["(1)", "(2)", "(3)"]),
    ("10", ["", "(a)", "(b)", "(c)"]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["", "(a)", "(b)"]),
    ("15", ["(1)", "(2)"]),
    ("16", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("17", ["(1)", "(2)", "(3)"]),
    ("18", ["(1)", "(2)"]),
    ("19", [""]),
    ("19A", ["(1)", "(2)", "(3)"]),
    ("19B", [""]),
    ("20", ["(1)", "(2)", "(3)"]),
    ("20A", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["", "(a)"]),
    ("24", [""]),
    ("25", ["", "(a)"]),
    ("25A", [""]),
    ("26", ["", "(a)"]),
    ("27", [""]),
    ("28", [""]),
    ("29A", ["", "(a)"]),
    ("30", [""]),
    ("31", [""]),
    ("32", [""]),
    ("33", ["(1)", "(2)", "(3)", "(4)"]),
    ("34", ["(1)", "(3)"])]


/-- Indian Telegraph Act, 1885: every section's subdivision paths. Source: India Code the-indian-telegraph-act-1885. -/
def index : ActIndex := {
  id := "indian-telegraph-act-1885", title := "Indian Telegraph Act, 1885",
  sections := s1}

theorem section_count : index.sections.length = 45 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["1", "34"] := by decide +kernel

end IndiaLaw.Corpus.A.IndianTelegraphAct1885
