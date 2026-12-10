import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.FugitiveEconomicOffendersAct2018
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(f)(i)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(i)(i)", "(1)(i)(ii)", "(1)(i)(iii)", "(1)(i)(iv)", "(1)(i)(v)", "(1)(i)(vi)", "(1)(i)(vii)", "(1)(i)(viii)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(n)", "(2)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)"]),
    ("5", ["(1)", "(2)", "(2)(a)", "(3)", "(4)"]),
    ("6", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("7", ["(1)", "(1)(i)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(3)(i)", "(3)(ii)"]),
    ("8", ["(1)", "(1)(i)", "(1)(ii)", "(1)(iii)", "(1)(iii)(a)", "(1)(iii)(b)", "(1)(iii)(c)", "(1)(iii)(d)", "(1)(iii)(e)", "(2)"]),
    ("9", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("10", ["(1)", "(2)", "(3)", "(3)(a)", "(4)", "(5)", "(6)", "(6)(a)", "(6)(b)"]),
    ("11", ["(1)", "(2)", "(3)", "(3)(a)", "(4)"]),
    ("12", ["(1)", "(2)", "(2)(a)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)", "(10)"]),
    ("13", ["(1)", "(2)"]),
    ("14", ["", "(a)", "(a)#2"]),
    ("15", ["(1)", "(2)", "(3)"]),
    ("16", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("17", ["(1)", "(2)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", ["(1)", "(2)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)"]),
    ("24", [""]),
    ("25", ["(1)", "(2)"]),
    ("26", ["(1)", "(2)", "(2)(i)", "(2)(iii)", "(2)(iii)(iv)", "(2)(iii)(v)", "(2)(iii)(vi)", "(2)(iii)(vii)"])]


/-- Fugitive Economic Offenders Act, 2018: every section's subdivision paths. Source: India Code the-fugitive-economic-offenders-act-2018. -/
def index : ActIndex := {
  id := "fugitive-economic-offenders-act-2018", title := "Fugitive Economic Offenders Act, 2018",
  sections := s1}

theorem section_count : index.sections.length = 26 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.FugitiveEconomicOffendersAct2018
