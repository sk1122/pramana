import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NavalAndAircraftPrizeAct1971
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)"]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(2)(a)", "(3)", "(4)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(2)", "(2)(a)", "(2)(b)"]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["(1)", "(2)"]),
    ("14", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("15", [""]),
    ("16", ["(1)", "(2)"]),
    ("17", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)", "(2)(p)", "(2)(q)", "(2)(r)", "(2)(s)", "(3)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", ["", "(a)"])]


/-- Naval and Aircraft Prize Act, 1971: every section's subdivision paths. Source: India Code the-naval-and-aircraft-prize-act-1971. -/
def index : ActIndex := {
  id := "naval-and-aircraft-prize-act-1971", title := "Naval and Aircraft Prize Act, 1971",
  sections := s1}

theorem section_count : index.sections.length = 20 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NavalAndAircraftPrizeAct1971
