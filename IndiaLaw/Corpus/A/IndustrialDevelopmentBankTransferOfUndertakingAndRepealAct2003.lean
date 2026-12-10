import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndustrialDevelopmentBankTransferOfUndertakingAndRepealAct2003
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)", "(4)(a)", "(5)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("14", ["(1)", "(2)"]),
    ("15", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(a)#2", "(2)(a)(i)", "(2)(a)(ii)", "(2)(a)(iii)", "(2)(a)(iv)", "(2)(a)(v)", "(2)(a)(vi)", "(2)(a)(vii)", "(2)(a)(viii)", "(2)(a)(ix)", "(2)(a)(x)", "(2)(a)(xi)", "(2)(a)(xii)", "(2)(a)(xiii)", "(2)(a)(xiv)", "(2)(a)(xv)", "(2)(a)(xvi)", "(2)(a)(xvii)", "(2)(b)#2", "(2)(lc)", "(2)(c)"])]


/-- Industrial Development Bank Transfer of Undertaking and Repeal Act, 2003: every section's subdivision paths. Source: India Code the-industrial-development-bank-transfer-of-undertaking-and-repeal-act-2003. -/
def index : ActIndex := {
  id := "industrial-development-bank-transfer-of-undertaking-and-repeal-act-2003", title := "Industrial Development Bank Transfer of Undertaking and Repeal Act, 2003",
  sections := s1}

theorem section_count : index.sections.length = 15 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.IndustrialDevelopmentBankTransferOfUndertakingAndRepealAct2003
