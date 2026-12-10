import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MurshidabadEstateAdministrationAct1933
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", ["", "(1)", "(2)", "(3)", "(4)", "(6)", "(7)"]),
    ("3", [""]),
    ("4", ["", "(a)", "(b)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["(1)", "(1)(a)"]),
    ("14", ["(1)", "(2)", "(2)(a)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", ["(1)", "(2)"]),
    ("19", ["(1)", "(2)", "(3)"]),
    ("20", [""]),
    ("21", [""]),
    ("22", ["(1)", "(2)", "(3)"]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(3)"])]


/-- Murshidabad Estate Administration Act, 1933: every section's subdivision paths. Source: India Code the-murshidabad-estate-administration-act-1933. -/
def index : ActIndex := {
  id := "murshidabad-estate-administration-act-1933", title := "Murshidabad Estate Administration Act, 1933",
  sections := s1}

theorem section_count : index.sections.length = 28 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["2"] := by decide +kernel

end IndiaLaw.Corpus.A.MurshidabadEstateAdministrationAct1933
