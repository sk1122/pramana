import IndiaLaw.Corpus.R.VoluntarySurrenderOfSalariesExemptionFromTaxationAct1961

namespace IndiaLaw.Corpus.R.VoluntarySurrenderOfSalariesExemptionFromTaxationAct1961
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"voluntary-surrender-of-salaries-exemption-from-taxation-act-1961", "3", ""⟩, ⟨"voluntary-surrender-of-salaries-exemption-from-taxation-act-1961", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.VoluntarySurrenderOfSalariesExemptionFromTaxationAct1961
