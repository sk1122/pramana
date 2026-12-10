import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DadraAndNagarHaveliAndDamanAndDiuMergerOfUnionTerritoriesAct2019
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", [""]),
    ("4", ["", "(i)", "(ii)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)"]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["", "(a)", "(b)"]),
    ("15", [""]),
    ("16", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""]),
    ("20", ["", "(1)", "(2)", "(2)(a)", "(2)(a)(i)"]),
    ("22", [""]),
    ("23", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"])]


/-- Dadra and Nagar Haveli and Daman and Diu Merger of Union Territories Act, 2019: every section's subdivision paths. Source: India Code the-dadra-and-nagar-haveli-and-daman-and-diu-merger-of-union-territories-act-2019. -/
def index : ActIndex := {
  id := "dadra-and-nagar-haveli-and-daman-and-diu-merger-of-union-territories-act-2019", title := "Dadra and Nagar Haveli and Daman and Diu Merger of Union Territories Act, 2019",
  sections := s1}

theorem section_count : index.sections.length = 22 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DadraAndNagarHaveliAndDamanAndDiuMergerOfUnionTerritoriesAct2019
