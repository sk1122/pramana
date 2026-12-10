import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RampurRazaLibraryAct1975
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(f)(i)", "(1)(f)(ii)", "(1)(f)(iii)", "(1)(g)", "(1)(h)", "(1)(i)", "(2)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("7", ["", "(a)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)", "(3)", "(4)"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)", "(3)"]),
    ("12", ["(1)", "(2)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(1)(i)", "(2)"]),
    ("16", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)"]),
    ("17", ["(1)", "(2)"]),
    ("18", [""]),
    ("19", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(3)", "(3)(a)", "(3)(b)"]),
    ("20", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("21", ["(1)", "(2)", "(3)", "(4)"]),
    ("22", ["(1)", "(2)"]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)"]),
    ("28", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(3)", "(4)"]),
    ("29", [""])]


/-- Rampur Raza Library Act, 1975: every section's subdivision paths. Source: India Code the-rampur-raza-library-act-1975. -/
def index : ActIndex := {
  id := "rampur-raza-library-act-1975", title := "Rampur Raza Library Act, 1975",
  sections := s1}

theorem section_count : index.sections.length = 29 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RampurRazaLibraryAct1975
