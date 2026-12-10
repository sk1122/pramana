import IndiaLaw.Corpus.R.SalariesAndAllowancesOfOfficersOfParliamentAct1953

namespace IndiaLaw.Corpus.R.SalariesAndAllowancesOfOfficersOfParliamentAct1953
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "4", "(2)(a)"⟩, ⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "11", ""⟩, "section 11"⟩,
  ⟨⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "5", "(a)"⟩, ⟨"salaries-and-allowances-of-ministers-act-1952", "5", ""⟩, "section 5 of the Salaries and Allowances of Ministers Act, 1952"⟩,
  ⟨⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "5", "(b)"⟩, ⟨"salaries-and-allowances-of-ministers-act-1952", "5", ""⟩, "section 5 of the Salaries and Allowances of Ministers Act, 1952"⟩,
  ⟨⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "6", "(1)"⟩, ⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "11", ""⟩, "section 11"⟩,
  ⟨⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "7", ""⟩, ⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "11", ""⟩, "section 11"⟩,
  ⟨⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "7A", "(2)"⟩, ⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "4", "(2)(a)"⟩, "clause (a) of sub-section (2) of section 4"⟩,
  ⟨⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "7A", "(2)"⟩, ⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "11", ""⟩, "section 11"⟩,
  ⟨⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "7A", "(3)"⟩, ⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "11", ""⟩, "section 11"⟩,
  ⟨⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "8", ""⟩, ⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "11", ""⟩, "section 11"⟩,
  ⟨⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "10A", "(a)"⟩, ⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "3", "(1)"⟩, "sub-section (1) of section 3"⟩,
  ⟨⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "10A", "(b)"⟩, ⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "4", "(1)"⟩, "sub-section (1) of section 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SalariesAndAllowancesOfOfficersOfParliamentAct1953
