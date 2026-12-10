import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DockWorkersRegulationOfEmploymentAct1948
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(aa)", "(b)", "(c)", "(d)", "(e)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(ff)", "(2)(g)", "(2)(gg)", "(2)(gg)(i)", "(2)(k)", "(3)", "(3)(a)"]),
    ("3A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("4", ["(1)", "(2)", "(3)"]),
    ("5", ["(1)", "(2)", "(2)(i)", "(3)", "(4)"]),
    ("5A", ["(1)", "(2)", "(3)", "(3)(i)", "(4)"]),
    ("5B", ["(1)", "(2)"]),
    ("5C", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("5D", [""]),
    ("5E", [""]),
    ("6", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(4)"]),
    ("6A", ["(1)", "(2)"]),
    ("6B", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)", "(3)(a)"]),
    ("6C", ["", "(a)"]),
    ("7", [""]),
    ("7A", [""]),
    ("8", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(gb)"]),
    ("8A", [""]),
    ("9", [""])]


/-- Dock Workers Regulation of Employment Act, 1948: every section's subdivision paths. Source: India Code the-dock-workers-regulation-of-employment-act-1948. -/
def index : ActIndex := {
  id := "dock-workers-regulation-of-employment-act-1948", title := "Dock Workers Regulation of Employment Act, 1948",
  sections := s1}

theorem section_count : index.sections.length = 20 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DockWorkersRegulationOfEmploymentAct1948
