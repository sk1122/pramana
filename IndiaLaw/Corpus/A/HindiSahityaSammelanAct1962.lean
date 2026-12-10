import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.HindiSahityaSammelanAct1962
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("4", ["(1)", "(2)", "(4)", "(4)(a)", "(4)(b)"]),
    ("5", ["", "(b)", "(c)"]),
    ("6", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)"]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)"]),
    ("9", ["(1)", "(2)", "(3)", "(4)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(3)", "(4)"]),
    ("12", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(2)", "(3)", "(4)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("16", ["(1)", "(2)", "(3)", "(4)"]),
    ("17", ["(1)", "(2)"]),
    ("18", ["", "(a)"]),
    ("19", ["", "(a)"])]


/-- Hindi Sahitya Sammelan Act, 1962: every section's subdivision paths. Source: India Code the-hindi-sahitya-sammelan-act-1962. -/
def index : ActIndex := {
  id := "hindi-sahitya-sammelan-act-1962", title := "Hindi Sahitya Sammelan Act, 1962",
  sections := s1}

theorem section_count : index.sections.length = 19 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["4"] := by decide +kernel

end IndiaLaw.Corpus.A.HindiSahityaSammelanAct1962
