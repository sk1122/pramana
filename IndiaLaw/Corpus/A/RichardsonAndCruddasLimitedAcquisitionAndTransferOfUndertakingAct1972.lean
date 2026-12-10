import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RichardsonAndCruddasLimitedAcquisitionAndTransferOfUndertakingAct1972
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(2)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)", "(3)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)"]),
    ("8", ["(1)", "(2)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)"]),
    ("11", [""]),
    ("12", ["(1)", "(2)", "(3)"]),
    ("13", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(6)"]),
    ("14", ["(1)", "(2)", "(3)"]),
    ("15", [""]),
    ("16", ["(1)", "(2)"]),
    ("17", ["(1)", "(2)"]),
    ("18", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)", "(4)"]),
    ("19", [""]),
    ("20", ["(1)", "(2)", "(2)(a)"]),
    ("21", ["(1)", "(2)"]),
    ("22", ["(1)", "(2)"]),
    ("23", ["(1)", "(2)"]),
    ("24", ["(1)", "(1)(a)"]),
    ("24A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("27", ["(1)", "(2)"]),
    ("28", ["(1)", "(2)"]),
    ("29", [""]),
    ("30", [""]),
    ("31", ["(1)", "(2)", "(2)(a)", "(2)(ba)", "(2)(bb)", "(2)(b)", "(2)(c)", "(3)"])]


/-- Richardson and Cruddas Limited Acquisition and Transfer of Undertaking Act, 1972: every section's subdivision paths. Source: India Code the-richardson-and-cruddas-limited-acquisition-and-transfer-of-undertaking-act-1972. -/
def index : ActIndex := {
  id := "richardson-and-cruddas-limited-acquisition-and-transfer-of-undertaking-act-1972", title := "Richardson and Cruddas Limited Acquisition and Transfer of Undertaking Act, 1972",
  sections := s1}

theorem section_count : index.sections.length = 30 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RichardsonAndCruddasLimitedAcquisitionAndTransferOfUndertakingAct1972
