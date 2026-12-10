import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.GoaDamanAndDiuMiningConcessionsAbolitionAndDeclarationAsMiningLeasesAct1987
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)"]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)"]),
    ("9", ["(1)", "(2)", "(3)", "(4)"]),
    ("10", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(6)(a)", "(6)(b)", "(6)(c)", "(6)(d)", "(7)", "(8)"]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["(1)", "(2)", "(2)(a)"]),
    ("17", ["(1)", "(2)"]),
    ("18", ["(1)", "(2)"]),
    ("19", [""]),
    ("20", ["(1)", "(2)"]),
    ("21", [""]),
    ("22", ["(1)", "(1)(a)", "(1)(b)", "(1)(b)(i)", "(2)", "(2)(a)"]),
    ("23", [""]),
    ("24", [""])]


/-- Goa Daman and Diu Mining Concessions Abolition and Declaration As Mining Leases Act, 1987: every section's subdivision paths. Source: India Code the-goa-daman-and-diu-mining-concessions-abolition-and-declaration-as-mining-leases-act-1987. -/
def index : ActIndex := {
  id := "goa-daman-and-diu-mining-concessions-abolition-and-declaration-as-mining-leases-act-1987", title := "Goa Daman and Diu Mining Concessions Abolition and Declaration As Mining Leases Act, 1987",
  sections := s1}

theorem section_count : index.sections.length = 24 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.GoaDamanAndDiuMiningConcessionsAbolitionAndDeclarationAsMiningLeasesAct1987
