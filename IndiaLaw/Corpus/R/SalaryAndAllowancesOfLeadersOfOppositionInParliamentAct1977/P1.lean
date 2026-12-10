import IndiaLaw.Corpus.R.SalaryAndAllowancesOfLeadersOfOppositionInParliamentAct1977

namespace IndiaLaw.Corpus.R.SalaryAndAllowancesOfLeadersOfOppositionInParliamentAct1977
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"salary-and-allowances-of-leaders-of-opposition-in-parliament-act-1977", "3", "(3)"⟩, ⟨"salaries-and-allowances-of-ministers-act-1952", "5", ""⟩, "section 5 of the Salaries and Allowances of Ministers Act, 1952"⟩,
  ⟨⟨"salary-and-allowances-of-leaders-of-opposition-in-parliament-act-1977", "9A", ""⟩, ⟨"salary-and-allowances-of-leaders-of-opposition-in-parliament-act-1977", "4", "(1)"⟩, "sub-section (1) of section 4"⟩,
  ⟨⟨"salary-and-allowances-of-leaders-of-opposition-in-parliament-act-1977", "10", "(2)(b)"⟩, ⟨"salary-and-allowances-of-leaders-of-opposition-in-parliament-act-1977", "5", ""⟩, "section 5"⟩,
  ⟨⟨"salary-and-allowances-of-leaders-of-opposition-in-parliament-act-1977", "10", "(2)(c)"⟩, ⟨"salary-and-allowances-of-leaders-of-opposition-in-parliament-act-1977", "6", ""⟩, "section 6"⟩,
  ⟨⟨"salary-and-allowances-of-leaders-of-opposition-in-parliament-act-1977", "10", "(2)(d)"⟩, ⟨"salary-and-allowances-of-leaders-of-opposition-in-parliament-act-1977", "8", ""⟩, "section 8"⟩,
  ⟨⟨"salary-and-allowances-of-leaders-of-opposition-in-parliament-act-1977", "10", "(2)(e)"⟩, ⟨"salary-and-allowances-of-leaders-of-opposition-in-parliament-act-1977", "8A", ""⟩, "section 8A"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SalaryAndAllowancesOfLeadersOfOppositionInParliamentAct1977
