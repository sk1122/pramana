import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.OfficialTrusteesAct1913
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(3)"]),
    ("2", ["", "(1)", "(3)"]),
    ("3", [""]),
    ("4", ["(1)"]),
    ("5", ["(a)"]),
    ("6", ["(1)", "(2)", "(2)(a)"]),
    ("7", [""]),
    ("8", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("9", ["(1)", "(2)"]),
    ("10", ["(1)", "(2)", "(3)"]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(2)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)"]),
    ("18", ["(1)", "(2)"]),
    ("19", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("20", ["(1)", "(1)(a)", "(2)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", ["(1)", "(2)", "(3)"]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", ["", "(a)"]),
    ("29", ["(1)", "(1)(a)", "(2)"]),
    ("30", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(3)", "(3A)", "(4)"]),
    ("31", [""]),
    ("32", [""]),
    ("32A", ["(1)", "(2)"]),
    ("33", [""])]


/-- Official Trustees Act, 1913: every section's subdivision paths. Source: India Code the-official-trustees-act-1913. -/
def index : ActIndex := {
  id := "official-trustees-act-1913", title := "Official Trustees Act, 1913",
  sections := s1}

theorem section_count : index.sections.length = 34 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["1", "2"] := by decide +kernel

end IndiaLaw.Corpus.A.OfficialTrusteesAct1913
