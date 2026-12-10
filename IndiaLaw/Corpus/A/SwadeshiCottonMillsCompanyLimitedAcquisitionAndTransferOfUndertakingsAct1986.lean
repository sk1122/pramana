import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SwadeshiCottonMillsCompanyLimitedAcquisitionAndTransferOfUndertakingsAct1986
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(k)(i)", "(k)(ii)", "(k)(iii)", "(k)(iv)", "(k)(v)", "(k)(vi)", "(l)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("5", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("6", ["(1)", "(2)", "(3)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("10", [""]),
    ("10A", [""]),
    ("11", [""]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(2)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(3)", "(4)"]),
    ("16", ["(1)", "(2)", "(3)"]),
    ("17", ["(1)", "(2)", "(3)"]),
    ("18", [""]),
    ("19", ["", "(a)", "(b)"]),
    ("20", ["(1)", "(2)"]),
    ("21", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)", "(5)(d)", "(6)", "(7)"]),
    ("22", ["(1)", "(2)"]),
    ("23", [""]),
    ("24", [""]),
    ("25", ["(1)", "(2)"]),
    ("26", ["", "(a)"]),
    ("27", ["", "(a)"]),
    ("28", ["(1)", "(2)", "(2)(a)"]),
    ("29", ["(1)", "(2)"]),
    ("30", ["(1)", "(2)"]),
    ("31", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("32", [""]),
    ("33", ["(1)", "(2)"])]


/-- Swadeshi Cotton Mills Company Limited Acquisition and Transfer of Undertakings Act, 1986: every section's subdivision paths. Source: India Code the-swadeshi-cotton-mills-company-limited-acquisition-and-transfer-of-undertakings-act-1986. -/
def index : ActIndex := {
  id := "swadeshi-cotton-mills-company-limited-acquisition-and-transfer-of-undertakings-act-1986", title := "Swadeshi Cotton Mills Company Limited Acquisition and Transfer of Undertakings Act, 1986",
  sections := s1}

theorem section_count : index.sections.length = 34 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SwadeshiCottonMillsCompanyLimitedAcquisitionAndTransferOfUndertakingsAct1986
