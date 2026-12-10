import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DurgahKhawajaSahebAct1955
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(d)(i)", "(d)(ii)", "(d)(iii)", "(d)(iv)", "(e)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(2)(a)", "(3)", "(4)"]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", [""]),
    ("11", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("14", ["(1)", "(2)", "(3)"]),
    ("15", [""]),
    ("16", ["(1)", "(1)(i)", "(1)(ii)", "(2)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["(1)", "(2)"]),
    ("20", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(3)", "(4)", "(5)", "(6)"]),
    ("21", [""]),
    ("22", [""])]


/-- Durgah Khawaja Saheb Act, 1955: every section's subdivision paths. Source: India Code the-durgah-khawaja-saheb-act-1955. -/
def index : ActIndex := {
  id := "durgah-khawaja-saheb-act-1955", title := "Durgah Khawaja Saheb Act, 1955",
  sections := s1}

theorem section_count : index.sections.length = 22 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DurgahKhawajaSahebAct1955
