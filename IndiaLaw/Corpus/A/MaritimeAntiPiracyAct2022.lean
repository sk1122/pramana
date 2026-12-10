import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MaritimeAntiPiracyAct2022
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(i)(ii)", "(1)(i)(iii)", "(1)(i)(i)", "(1)(i)(i)#2", "(1)(j)", "(1)(j)(i)", "(1)(j)(ii)", "(1)(k)", "(2)"]),
    ("3", ["", "(i)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(2)"]),
    ("8", ["", "(i)"]),
    ("9", ["", "(i)", "(ii)"]),
    ("10", ["(1)", "(1)(a)", "(1)(b)", "(1)(b)(i)", "(2)", "(3)", "(4)", "(5)"]),
    ("11", ["", "(a)", "(b)"]),
    ("12", ["(1)", "(1)(a)", "(2)"]),
    ("13", [""]),
    ("14", ["(1)", "(2)", "(3)"]),
    ("15", ["(1)", "(2)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)"])]


/-- Maritime Anti Piracy Act, 2022: every section's subdivision paths. Source: India Code the-maritime-anti-piracy-act-2022. -/
def index : ActIndex := {
  id := "maritime-anti-piracy-act-2022", title := "Maritime Anti Piracy Act, 2022",
  sections := s1}

theorem section_count : index.sections.length = 15 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MaritimeAntiPiracyAct2022
