import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndustrialReconstructionBankTransferOfUndertakingsAndRepealAct1997
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(4)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["", "(a)", "(b)"]),
    ("13", ["", "(2)", "(2)(b)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)"])]


/-- Industrial Reconstruction Bank Transfer of Undertakings and Repeal Act, 1997: every section's subdivision paths. Source: India Code the-industrial-reconstruction-bank-transfer-of-undertakings-and-repeal-act-1997. -/
def index : ActIndex := {
  id := "industrial-reconstruction-bank-transfer-of-undertakings-and-repeal-act-1997", title := "Industrial Reconstruction Bank Transfer of Undertakings and Repeal Act, 1997",
  sections := s1}

theorem section_count : index.sections.length = 15 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["13"] := by decide +kernel

end IndiaLaw.Corpus.A.IndustrialReconstructionBankTransferOfUndertakingsAndRepealAct1997
