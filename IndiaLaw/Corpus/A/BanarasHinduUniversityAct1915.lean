import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BanarasHinduUniversityAct1915
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)"]),
    ("3", ["(1)", "(2)"]),
    ("4", [""]),
    ("4A", ["", "(a)", "(5A)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("6", ["", "(a)"]),
    ("7", ["(1)", "(2)"]),
    ("7A", ["(1)", "(2)"]),
    ("7B", ["(1)", "(3)", "(4)", "(5)", "(6)"]),
    ("7C", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("8", [""]),
    ("8A", ["", "(a)", "(a)#2", "(b)"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)"]),
    ("12", [""]),
    ("12A", [""]),
    ("12B", ["(1)", "(1)(a)", "(1)(c)", "(2)"]),
    ("13", ["(1)", "(2)", "(3)"]),
    ("13A", ["(1)", "(2)", "(3)"]),
    ("14", ["", "(a)"]),
    ("15", ["(1)", "(1A)", "(2)"]),
    ("16", [""]),
    ("16A", [""]),
    ("16B", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("16C", ["", "(a)"]),
    ("16D", [""]),
    ("17", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(n)", "(1)(o)", "(1)(p)", "(2)", "(3)", "(4)"]),
    ("18", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(ff)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(ll)", "(1)(m)", "(1)(mmm)", "(1)(n)", "(2)", "(3)", "(3)(a)", "(4)", "(5)", "(6)", "(7)"]),
    ("19", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)", "(5)"]),
    ("19A", [""]),
    ("20", ["(1)", "(2)", "(3)"])]


/-- Banaras Hindu University Act, 1915: every section's subdivision paths. Source: India Code the-banaras-hindu-university-act-1915. -/
def index : ActIndex := {
  id := "banaras-hindu-university-act-1915", title := "Banaras Hindu University Act, 1915",
  sections := s1}

theorem section_count : index.sections.length = 32 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["7B"] := by decide +kernel

end IndiaLaw.Corpus.A.BanarasHinduUniversityAct1915
