import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AntiHijackingAct2016
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(i)(i)", "(i)(ii)", "(i)(iii)", "(i)(iv)", "(i)(v)", "(i)(vi)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(d)", "(2)(e)", "(3)", "(3)(a)", "(3)(a)(i)", "(4)"]),
    ("4", ["", "(a)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)"]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(c)", "(1)(d)", "(2)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(3)"]),
    ("12", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("13", [""]),
    ("14", ["(1)", "(2)"]),
    ("15", [""]),
    ("16", ["", "(a)"]),
    ("17", ["(1)", "(2)"]),
    ("18", ["(1)", "(2)", "(3)", "(4)"]),
    ("19", [""]),
    ("20", ["(1)", "(2)"]),
    ("21", ["(1)", "(2)", "(2)(a)", "(2)(a)#2", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)"])]


/-- Anti Hijacking Act, 2016: every section's subdivision paths. Source: India Code the-anti-hijacking-act-2016. -/
def index : ActIndex := {
  id := "anti-hijacking-act-2016", title := "Anti Hijacking Act, 2016",
  sections := s1}

theorem section_count : index.sections.length = 21 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AntiHijackingAct2016
