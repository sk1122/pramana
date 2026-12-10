import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.OilfieldsRegulationAndDevelopmentAct1948
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(c)", "(d)", "(e)"]),
    ("4", ["(1)", "(2)"]),
    ("4A", [""]),
    ("5", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(ca)", "(2)(cb)", "(2)(d)", "(2)(f)", "(3)"]),
    ("6", ["(1)", "(2)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(ga)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(m)", "(2)(n)", "(2)(o)", "(2)(p)", "(2)(q)", "(2)(r)"]),
    ("6A", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("7", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("9A", ["(1)", "(2)", "(3)"]),
    ("9B", ["(1)", "(2)"]),
    ("10", [""]),
    ("11", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("12", [""]),
    ("13", [""]),
    ("13A", [""]),
    ("14", ["", "(1)", "(1)(i)", "(1)(ii)", "(1)(ii)(a)", "(3)", "(3)(a)", "(4)", "(4)(a)", "(5)", "(5)(a)", "(5)(a)#2", "(5)(a)#3", "(5)(a)#4", "(1)#2", "(1)(i)#2", "(1)(ii)#2", "(1)(ii)(a)#2", "(2)", "(3)#2", "(3)(a)#2", "(4)#2", "(2)#2", "(2)(a)", "(2)(b)", "(3)#3", "(3)(a)#3", "(4)#3", "(4)(a)#2", "(4)(a)#3", "(4)(a)#4", "(4)(a)#5", "(1)#3", "(1)(a)", "(2)#3", "(3)#4", "(4)#4", "(1)#4", "(2)#4", "(3)#5", "(4)#5", "(5)#2"])]


/-- Oilfields Regulation and Development Act, 1948: every section's subdivision paths. Source: India Code the-oilfields-regulation-and-development-act-1948. -/
def index : ActIndex := {
  id := "oilfields-regulation-and-development-act-1948", title := "Oilfields Regulation and Development Act, 1948",
  sections := s1}

theorem section_count : index.sections.length = 19 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["14"] := by decide +kernel

end IndiaLaw.Corpus.A.OilfieldsRegulationAndDevelopmentAct1948
