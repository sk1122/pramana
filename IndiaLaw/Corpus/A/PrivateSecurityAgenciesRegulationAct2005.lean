import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PrivateSecurityAgenciesRegulationAct2005
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)"]),
    ("3", ["(1)", "(2)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(1)(a)", "(2)"]),
    ("7", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(4)", "(4)(a)", "(5)", "(5)(a)", "(5)(b)"]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("10", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(3)", "(3)(i)", "(3)(ii)", "(3)(iii)", "(3)(iv)", "(3)(v)"]),
    ("11", ["(1)", "(2)"]),
    ("12", [""]),
    ("13", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(k)(i)", "(1)(k)(ii)", "(1)(k)(iii)", "(1)(k)(iv)", "(2)", "(3)", "(4)"]),
    ("14", ["(1)", "(2)", "(3)"]),
    ("15", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(3)"]),
    ("18", ["(1)", "(2)", "(3)"]),
    ("19", ["", "(a)"]),
    ("20", ["(1)"]),
    ("21", [""]),
    ("22", ["(1)", "(2)", "(2)(a)"]),
    ("23", [""]),
    ("24", [""]),
    ("25", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(3)", "(4)", "(2)#2", "(3)#2", "(4)#2", "(5)", "(6)", "(7)", "(8)", "(9)"])]


/-- Private Security Agencies Regulation Act, 2005: every section's subdivision paths. Source: India Code the-private-security-agencies-regulation-act-2005. -/
def index : ActIndex := {
  id := "private-security-agencies-regulation-act-2005", title := "Private Security Agencies Regulation Act, 2005",
  sections := s1}

theorem section_count : index.sections.length = 25 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PrivateSecurityAgenciesRegulationAct2005
