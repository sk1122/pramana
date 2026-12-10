import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalHighwaysAct1956
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("2", ["(1)", "(2)", "(3)"]),
    ("3", ["", "(a)", "(b)"]),
    ("3A", ["(1)", "(2)", "(3)"]),
    ("3B", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("3C", ["(1)", "(2)", "(3)"]),
    ("3D", ["(1)", "(2)", "(3)", "(4)"]),
    ("3E", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("3F", [""]),
    ("3G", ["(1)", "(2)", "(3)", "(4)", "(5)", "(7)", "(7)(a)", "(7)(b)", "(7)(c)", "(7)(d)"]),
    ("3H", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("3I", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("3J", [""]),
    ("4", ["", "(ii)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", [""]),
    ("8A", ["(1)", "(2)", "(3)"]),
    ("8B", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)", "(2)(a)", "(2)(aa)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)"]),
    ("10", [""])]


/-- National Highways Act, 1956: every section's subdivision paths. Source: India Code the-national-highways-act-1956. -/
def index : ActIndex := {
  id := "national-highways-act-1956", title := "National Highways Act, 1956",
  sections := s1}

theorem section_count : index.sections.length = 21 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["3G"] := by decide +kernel

end IndiaLaw.Corpus.A.NationalHighwaysAct1956
