import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AndhraPradeshAndMysoreTransferOfTerritoryAct1968
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", ["", "(a)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)"]),
    ("12", ["", "(a)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(a)(i)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["(1)", "(2)"])]


/-- Andhra Pradesh and Mysore Transfer of Territory Act, 1968: every section's subdivision paths. Source: India Code the-andhra-pradesh-and-mysore-transfer-of-territory-act-1968. -/
def index : ActIndex := {
  id := "andhra-pradesh-and-mysore-transfer-of-territory-act-1968", title := "Andhra Pradesh and Mysore Transfer of Territory Act, 1968",
  sections := s1}

theorem section_count : index.sections.length = 19 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AndhraPradeshAndMysoreTransferOfTerritoryAct1968
