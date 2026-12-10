import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SalaryAndAllowancesOfLeadersOfOppositionInParliamentAct1977
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", ["(1)", "(2)", "(2)(a)"]),
    ("5", ["(1)", "(1)(a)", "(1)(a)(i)", "(2)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)"]),
    ("8A", [""]),
    ("9", [""]),
    ("9A", [""]),
    ("10", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)"]),
    ("11", [""]),
    ("12", [""])]


/-- Salary and Allowances of Leaders of Opposition in Parliament Act, 1977: every section's subdivision paths. Source: India Code the-salary-and-allowances-of-leaders-of-opposition-in-parliament-act-1977. -/
def index : ActIndex := {
  id := "salary-and-allowances-of-leaders-of-opposition-in-parliament-act-1977", title := "Salary and Allowances of Leaders of Opposition in Parliament Act, 1977",
  sections := s1}

theorem section_count : index.sections.length = 14 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SalaryAndAllowancesOfLeadersOfOppositionInParliamentAct1977
