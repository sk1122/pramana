import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.OilAndNaturalGasCommissionTransferOfUndertakingAndRepealAct1993
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(4)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(3)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("9", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)", "(4)"]),
    ("10", ["(1)", "(2)", "(3)"]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)"])]


/-- Oil and Natural Gas Commission Transfer of Undertaking and Repeal Act, 1993: every section's subdivision paths. Source: India Code the-oil-and-natural-gas-commission-transfer-of-undertaking-and-repeal-act-1993. -/
def index : ActIndex := {
  id := "oil-and-natural-gas-commission-transfer-of-undertaking-and-repeal-act-1993", title := "Oil and Natural Gas Commission Transfer of Undertaking and Repeal Act, 1993",
  sections := s1}

theorem section_count : index.sections.length = 12 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.OilAndNaturalGasCommissionTransferOfUndertakingAndRepealAct1993
