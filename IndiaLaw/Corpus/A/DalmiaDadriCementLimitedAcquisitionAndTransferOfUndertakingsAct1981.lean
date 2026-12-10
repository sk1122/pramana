import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DalmiaDadriCementLimitedAcquisitionAndTransferOfUndertakingsAct1981
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("5", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)", "(4)"]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("13", ["(1)", "(2)"]),
    ("14", ["(1)", "(2)", "(3)", "(4)"]),
    ("15", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("16", ["(1)", "(2)", "(3)"]),
    ("17", [""]),
    ("18", ["", "(a)", "(b)"]),
    ("19", ["(1)", "(2)"]),
    ("20", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)", "(5)(d)", "(6)", "(7)"]),
    ("21", [""]),
    ("22", ["(1)", "(2)"]),
    ("23", [""]),
    ("24", [""]),
    ("25", ["", "(a)"]),
    ("26", ["(1)", "(2)"]),
    ("27", ["(1)", "(2)"]),
    ("28", ["", "(a)"]),
    ("28A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("29", [""]),
    ("30", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(cb)", "(3)"]),
    ("31", [""]),
    ("32", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(a)(ii)", "(2)(a)(iii)", "(2)(a)(iv)", "(2)(a)#2", "(2)(a)#3"])]


/-- Dalmia Dadri Cement Limited Acquisition and Transfer of Undertakings Act, 1981: every section's subdivision paths. Source: India Code the-dalmia-dadri-cement-limited-acquisition-and-transfer-of-undertakings-act-1981. -/
def index : ActIndex := {
  id := "dalmia-dadri-cement-limited-acquisition-and-transfer-of-undertakings-act-1981", title := "Dalmia Dadri Cement Limited Acquisition and Transfer of Undertakings Act, 1981",
  sections := s1}

theorem section_count : index.sections.length = 33 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DalmiaDadriCementLimitedAcquisitionAndTransferOfUndertakingsAct1981
