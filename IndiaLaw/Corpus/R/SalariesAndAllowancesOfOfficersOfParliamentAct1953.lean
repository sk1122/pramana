import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.SalariesAndAllowancesOfMinistersAct1952
import IndiaLaw.Corpus.A.SalariesAndAllowancesOfOfficersOfParliamentAct1953
import IndiaLaw.Corpus.A.SalaryAllowancesAndPensionOfMembersOfParliamentAct1954

namespace IndiaLaw.Corpus.R.SalariesAndAllowancesOfOfficersOfParliamentAct1953
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.SalariesAndAllowancesOfMinistersAct1952.index, IndiaLaw.Corpus.A.SalariesAndAllowancesOfOfficersOfParliamentAct1953.index, IndiaLaw.Corpus.A.SalaryAllowancesAndPensionOfMembersOfParliamentAct1954.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "6", "(1A)"⟩, ⟨"salaries-and-allowances-of-ministers-act-1952", "6", "(1A)"⟩, "sub-section (1A) of section 6 of the Salaries and Allowances of Ministers Act, 1952"⟩,
  ⟨⟨"salaries-and-allowances-of-officers-of-parliament-act-1953", "7A", "(1)"⟩, ⟨"salary-allowances-and-pension-of-members-of-parliament-act-1954", "8A", ""⟩, "sub-section (1A) of section 8A of the Salary, Allowances and Pension of Members of Parliament Act, 1954"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.SalariesAndAllowancesOfOfficersOfParliamentAct1953
