import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SalariesAndAllowancesOfOfficersOfParliamentAct1953
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", ["(1)", "(2)", "(2)(a)"]),
    ("5", ["", "(a)", "(b)"]),
    ("6", ["(1)", "(1)(a)", "(1)(a)(i)", "(1A)", "(2)"]),
    ("7", [""]),
    ("7A", ["(1)", "(2)", "(3)", "(3)(a)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("10A", ["", "(a)", "(b)"]),
    ("11", ["(1)", "(2)", "(3)"])]


/-- Salaries and Allowances of Officers of Parliament Act, 1953: every section's subdivision paths. Source: India Code the-salaries-and-allowances-of-officers-of-parliament-act-1953. -/
def index : ActIndex := {
  id := "salaries-and-allowances-of-officers-of-parliament-act-1953", title := "Salaries and Allowances of Officers of Parliament Act, 1953",
  sections := s1}

theorem section_count : index.sections.length = 13 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SalariesAndAllowancesOfOfficersOfParliamentAct1953
