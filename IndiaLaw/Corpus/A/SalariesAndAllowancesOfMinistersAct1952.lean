import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SalariesAndAllowancesOfMinistersAct1952
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(2)", "(2)(a)"]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(d)", "(2)"]),
    ("6", ["(1)", "(1)(a)", "(1)(a)(i)", "(2)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("10A", [""]),
    ("11", ["(1)", "(2)"]),
    ("12", [""])]


/-- Salaries and Allowances of Ministers Act, 1952: every section's subdivision paths. Source: India Code the-salaries-and-allowances-of-ministers-act-1952. -/
def index : ActIndex := {
  id := "salaries-and-allowances-of-ministers-act-1952", title := "Salaries and Allowances of Ministers Act, 1952",
  sections := s1}

theorem section_count : index.sections.length = 13 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SalariesAndAllowancesOfMinistersAct1952
