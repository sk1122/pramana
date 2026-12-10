import IndiaLaw.Corpus.R.SalariesAndAllowancesOfMinistersAct1952

namespace IndiaLaw.Corpus.R.SalariesAndAllowancesOfMinistersAct1952
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"salaries-and-allowances-of-ministers-act-1952", "5", "(2)"⟩, ⟨"salaries-and-allowances-of-ministers-act-1952", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"salaries-and-allowances-of-ministers-act-1952", "10A", ""⟩, ⟨"salaries-and-allowances-of-ministers-act-1952", "4", "(1)"⟩, "sub-section (1) of section 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SalariesAndAllowancesOfMinistersAct1952
