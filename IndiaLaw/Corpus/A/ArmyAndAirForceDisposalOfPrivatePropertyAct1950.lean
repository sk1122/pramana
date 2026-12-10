import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ArmyAndAirForceDisposalOfPrivatePropertyAct1950
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(1)", "(2)", "(3)", "(3)(i)", "(3)(i)(a)", "(3)(i)(b)", "(3)(i)(c)", "(3)(i)(a)#2", "(3)(i)(b)#2", "(3)(i)(c)#2", "(4)", "(5)"]),
    ("3", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)", "(5)", "(5)(i)", "(6)", "(7)", "(7)(a)"]),
    ("4", ["", "(i)", "(ii)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("8", ["", "(a)", "(b)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(3)"])]


/-- Army and Air Force Disposal of Private Property Act, 1950: every section's subdivision paths. Source: India Code the-army-and-air-force-disposal-of-private-property-act-1950. -/
def index : ActIndex := {
  id := "army-and-air-force-disposal-of-private-property-act-1950", title := "Army and Air Force Disposal of Private Property Act, 1950",
  sections := s1}

theorem section_count : index.sections.length = 16 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ArmyAndAirForceDisposalOfPrivatePropertyAct1950
