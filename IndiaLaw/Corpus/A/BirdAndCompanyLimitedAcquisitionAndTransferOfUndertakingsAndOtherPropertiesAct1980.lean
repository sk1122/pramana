import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BirdAndCompanyLimitedAcquisitionAndTransferOfUndertakingsAndOtherPropertiesAct1980
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(3)(a)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("6", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("7", ["(1)", "(2)"]),
    ("8", ["", "(2)", "(3)", "(4)"]),
    ("9", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)"]),
    ("10", ["(1)", "(2)", "(3)"]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(2)", "(3)", "(4)"]),
    ("14", ["(1)", "(2)", "(3)", "(4)"]),
    ("15", ["(1)", "(2)", "(3)"]),
    ("16", [""]),
    ("17", ["", "(a)", "(b)", "(c)"]),
    ("18", ["(1)", "(2)"]),
    ("19", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)", "(5)(d)", "(6)", "(7)"]),
    ("20", [""]),
    ("21", ["(1)", "(2)"]),
    ("22", [""]),
    ("23", [""]),
    ("24", ["", "(a)"]),
    ("25", ["", "(a)"]),
    ("26", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("27", [""]),
    ("28", ["(1)", "(2)"]),
    ("29", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)"]),
    ("30", [""]),
    ("31", ["(1)", "(2)"]),
    ("32", [""]),
    ("33", [""]),
    ("34", [""]),
    ("35", ["", "(a)", "(a)(i)", "(a)(ii)", "(a)(iii)", "(a)(iv)", "(a)(i)#2", "(a)(ii)#2", "(a)(iii)#2", "(a)(iv)#2", "(a)#2", "(a)#3"])]


/-- Bird and Company Limited Acquisition and Transfer of Undertakings and Other Properties Act, 1980: every section's subdivision paths. Source: India Code the-bird-and-company-limited-acquisition-and-transfer-of-undertakings-and-other-properties-act-1980. -/
def index : ActIndex := {
  id := "bird-and-company-limited-acquisition-and-transfer-of-undertakings-and-other-properties-act-1980", title := "Bird and Company Limited Acquisition and Transfer of Undertakings and Other Properties Act, 1980",
  sections := s1}

theorem section_count : index.sections.length = 35 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["1", "8"] := by decide +kernel

end IndiaLaw.Corpus.A.BirdAndCompanyLimitedAcquisitionAndTransferOfUndertakingsAndOtherPropertiesAct1980
