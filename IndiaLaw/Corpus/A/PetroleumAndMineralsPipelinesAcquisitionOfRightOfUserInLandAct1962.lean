import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PetroleumAndMineralsPipelinesAcquisitionOfRightOfUserInLandAct1962
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(b)(i)", "(ba)", "(c)", "(d)"]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", ["", "(b)", "(c)", "(d)", "(e)"]),
    ("5", ["(1)", "(2)", "(3)"]),
    ("6", ["(1)", "(2)", "(3)", "(3A)", "(4)"]),
    ("7", ["(1)", "(1)(i)", "(1)(i)(a)", "(1)(i)(b)", "(1)(i)(c)", "(1)(ia)", "(2)"]),
    ("8", [""]),
    ("9", ["(1)", "(1)(i)", "(1)(ii)", "(2)", "(3)", "(3)(a)"]),
    ("10", ["(1)", "(2)", "(3)", "(3)(i)", "(3)(ii)", "(4)", "(5)", "(6)"]),
    ("11", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("12", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("13", ["(1)", "(2)"]),
    ("14", [""]),
    ("15", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)"]),
    ("15A", ["(1)"]),
    ("15B", ["(1)", "(2)"]),
    ("16", [""]),
    ("16A", ["", "(i)"]),
    ("16B", [""]),
    ("16C", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("16D", [""]),
    ("17", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("18", ["", "(i)"])]


/-- Petroleum and Minerals Pipelines Acquisition of Right of User in Land Act, 1962: every section's subdivision paths. Source: India Code the-petroleum-and-minerals-pipelines-acquisition-of-right-of-user-in-land-act-1962. -/
def index : ActIndex := {
  id := "petroleum-and-minerals-pipelines-acquisition-of-right-of-user-in-land-act-1962", title := "Petroleum and Minerals Pipelines Acquisition of Right of User in Land Act, 1962",
  sections := s1}

theorem section_count : index.sections.length = 24 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PetroleumAndMineralsPipelinesAcquisitionOfRightOfUserInLandAct1962
