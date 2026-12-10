import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalCompanyLimitedAcquisitionAndTransferOfUndertakingsAct1980
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)", "(3)"]),
    ("13", ["(1)", "(2)"]),
    ("14", ["(1)", "(2)"]),
    ("15", ["(1)", "(2)", "(3)", "(4)"]),
    ("16", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)"]),
    ("17", ["(1)", "(2)", "(3)"]),
    ("18", [""]),
    ("19", ["", "(a)", "(b)"]),
    ("20", ["(1)", "(2)"]),
    ("21", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)", "(5)(d)", "(6)", "(7)"]),
    ("22", [""]),
    ("23", ["(1)", "(2)"]),
    ("24", [""]),
    ("25", [""]),
    ("26", ["(1)", "(2)"]),
    ("27", ["", "(a)", "(b)"]),
    ("28", ["", "(a)"]),
    ("29", ["", "(a)"]),
    ("30", ["(1)", "(2)", "(2)(a)"]),
    ("31", ["(1)", "(2)"]),
    ("32", ["(1)", "(2)"]),
    ("33", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)"]),
    ("34", [""]),
    ("35", ["(1)", "(2)", "(2)(i)"])]


/-- National Company Limited Acquisition and Transfer of Undertakings Act, 1980: every section's subdivision paths. Source: India Code the-national-company-limited-acquisition-and-transfer-of-undertakings-act-1980. -/
def index : ActIndex := {
  id := "national-company-limited-acquisition-and-transfer-of-undertakings-act-1980", title := "National Company Limited Acquisition and Transfer of Undertakings Act, 1980",
  sections := s1}

theorem section_count : index.sections.length = 35 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NationalCompanyLimitedAcquisitionAndTransferOfUndertakingsAct1980
