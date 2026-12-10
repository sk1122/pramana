import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.UnitTrustOfIndiaTransferOfUndertakingAndRepealAct2002
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("7", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)"]),
    ("10", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(g)(i)", "(1)(g)(ii)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(n)", "(1)(o)", "(2)"]),
    ("11", ["(1)", "(2)", "(3)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["(1)", "(2)"]),
    ("20", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)"]),
    ("21", ["(1)", "(2)", "(3)", "(4)"]),
    ("22", [""]),
    ("23", [""]),
    ("24", ["(1)", "(2)"]),
    ("25", ["(1)", "(2)"])]


/-- Unit Trust of India Transfer of Undertaking and Repeal Act, 2002: every section's subdivision paths. Source: India Code the-unit-trust-of-india-transfer-of-undertaking-and-repeal-act-2002. -/
def index : ActIndex := {
  id := "unit-trust-of-india-transfer-of-undertaking-and-repeal-act-2002", title := "Unit Trust of India Transfer of Undertaking and Repeal Act, 2002",
  sections := s1}

theorem section_count : index.sections.length = 25 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.UnitTrustOfIndiaTransferOfUndertakingAndRepealAct2002
