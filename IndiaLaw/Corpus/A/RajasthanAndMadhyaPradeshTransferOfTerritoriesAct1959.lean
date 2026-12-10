import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RajasthanAndMadhyaPradeshTransferOfTerritoriesAct1959
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", ["", "(a)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)"]),
    ("8", [""]),
    ("9", ["(1)", "(2)"]),
    ("10", ["", "(a)"]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(a)(i)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["(1)", "(2)"])]


/-- Rajasthan and Madhya Pradesh Transfer of Territories Act, 1959: every section's subdivision paths. Source: India Code the-rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959. -/
def index : ActIndex := {
  id := "rajasthan-and-madhya-pradesh-transfer-of-territories-act-1959", title := "Rajasthan and Madhya Pradesh Transfer of Territories Act, 1959",
  sections := s1}

theorem section_count : index.sections.length = 17 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RajasthanAndMadhyaPradeshTransferOfTerritoriesAct1959
