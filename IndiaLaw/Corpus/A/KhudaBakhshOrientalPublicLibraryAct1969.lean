import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.KhudaBakhshOrientalPublicLibraryAct1969
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("7", ["", "(a)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)", "(3)", "(4)"]),
    ("10", ["(1)", "(2)"]),
    ("11", [""]),
    ("12", ["(1)", "(2)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(1)(i)", "(2)"]),
    ("16", ["(1)", "(2)", "(2)(a)"]),
    ("17", ["(1)", "(2)"]),
    ("18", [""]),
    ("19", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(3)"]),
    ("20", ["(1)", "(2)", "(3)", "(4)"]),
    ("21", ["(1)", "(2)", "(3)", "(4)"]),
    ("22", ["(1)", "(2)"]),
    ("23", ["(1)", "(2)"]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)"]),
    ("28", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(3)", "(4)"])]


/-- Khuda Bakhsh Oriental Public Library Act, 1969: every section's subdivision paths. Source: India Code the-khuda-bakhsh-oriental-public-library-act-1969. -/
def index : ActIndex := {
  id := "khuda-bakhsh-oriental-public-library-act-1969", title := "Khuda Bakhsh Oriental Public Library Act, 1969",
  sections := s1}

theorem section_count : index.sections.length = 28 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.KhudaBakhshOrientalPublicLibraryAct1969
