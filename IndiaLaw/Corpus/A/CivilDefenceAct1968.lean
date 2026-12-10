import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CivilDefenceAct1968
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(i)(i)", "(1)(i)(ii)", "(1)(i)(iii)", "(1)(i)(iv)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(n)", "(1)(o)", "(1)(o)(i)", "(1)(o)(ii)", "(1)(o)(iii)", "(1)(o)(iv)", "(1)(o)(v)", "(1)(o)(vi)", "(1)(o)(vii)", "(1)(o)(viii)", "(1)(o)(ix)", "(1)(p)", "(1)(q)", "(1)(r)", "(1)(s)", "(1)(t)", "(1)(u)", "(1)(v)", "(1)(w)", "(1)(w)(i)", "(1)(w)(ii)", "(1)(x)", "(1)(y)", "(1)(z)", "(2)", "(3)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("10", ["", "(a)"]),
    ("11", ["(1)", "(2)"]),
    ("11A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("12", ["(1)", "(2)"]),
    ("13", [""]),
    ("14", ["(1)", "(2)"]),
    ("15", [""]),
    ("16", [""]),
    ("16A", [""]),
    ("16B", [""]),
    ("17", ["", "(a)", "(b)"]),
    ("18", ["(1)", "(2)"]),
    ("19", [""]),
    ("19A", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("20", [""])]


/-- Civil Defence Act, 1968: every section's subdivision paths. Source: India Code the-civil-defence-act-1968. -/
def index : ActIndex := {
  id := "civil-defence-act-1968", title := "Civil Defence Act, 1968",
  sections := s1}

theorem section_count : index.sections.length = 24 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CivilDefenceAct1968
