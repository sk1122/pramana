import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BankingCompaniesAcquisitionAndTransferOfUndertakingsAct1970
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(fa)", "(g)", "(h)", "(i)"]),
    ("3", ["(1)", "(2)", "(2B)", "(2B)(a)", "(2B)(b)", "(2B)(c)", "(2BB)", "(2BB)(a)", "(2BB)(b)", "(2BB)(b)(i)", "(2BB)(b)(ii)", "(2BBB)", "(2C)", "(2D)", "(2E)", "(2F)", "(2F)(i)", "(2F)(ii)", "(2F)(iii)", "(2G)", "(3)", "(4)", "(5)", "(6)", "(6)(a)"]),
    ("3A", [""]),
    ("3B", [""]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("6", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)"]),
    ("7", ["(1)", "(2)", "(4)", "(5)", "(6)"]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(ca)", "(2)(d)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(e)", "(3)(f)", "(3)(g)", "(3)(h)", "(3)(i)", "(3A)", "(3A)(i)", "(3AA)", "(3AB)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(6)"]),
    ("9A", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"]),
    ("10", ["(1)", "(2)", "(3)", "(3)(a)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(d)", "(4)(a)#2", "(4)(a)(i)", "(5)", "(6)", "(7)", "(8)", "(9)"]),
    ("10A", ["(1)", "(2)", "(3)"]),
    ("10B", ["(1)", "(2)", "(3)", "(3)(ii)", "(3)(ii)(iii)", "(3A)", "(4)"]),
    ("11", [""]),
    ("12", ["(1)", "(2)", "(3)", "(4)"]),
    ("12A", ["(1)", "(2)", "(3)"]),
    ("13", ["(1)", "(2)", "(3)", "(4)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(3)"]),
    ("16", ["(1)", "(2)"]),
    ("16A", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("17", [""]),
    ("18", [""]),
    ("18A", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(5)", "(6)", "(7)", "(8)", "(9)", "(10)"]),
    ("19", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(ba)", "(2)(bb)", "(2)(bc)", "(2)(bd)", "(2)(be)", "(2)(bf)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(3)", "(4)"]),
    ("20", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(a)(i)", "(4)(a)(ii)", "(4)(a)#2", "(4)(a)(iii)", "(4)(b)", "(4)(a)#3", "(4)(b)#2"]),
    ("21", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"])]


/-- Banking Companies Acquisition and Transfer of Undertakings Act, 1970: every section's subdivision paths. Source: India Code the-banking-companies-acquisition-and-transfer-of-undertakings-act-1970. -/
def index : ActIndex := {
  id := "banking-companies-acquisition-and-transfer-of-undertakings-act-1970", title := "Banking Companies Acquisition and Transfer of Undertakings Act, 1970",
  sections := s1}

theorem section_count : index.sections.length = 29 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["7"] := by decide +kernel

end IndiaLaw.Corpus.A.BankingCompaniesAcquisitionAndTransferOfUndertakingsAct1970
