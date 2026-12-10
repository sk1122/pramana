import IndiaLaw.Corpus.R.TransgenderPersonsProtectionOfRightsAct2019

namespace IndiaLaw.Corpus.R.TransgenderPersonsProtectionOfRightsAct2019
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "2", "(b)(i)"⟩, ⟨"companies-act-2013", "2", ""⟩, "section 2 of the Companies Act, 2013"⟩,
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "2", "(g)"⟩, ⟨"transgender-persons-protection-of-rights-act-2019", "16", ""⟩, "section 16"⟩,
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "6", "(1)"⟩, ⟨"transgender-persons-protection-of-rights-act-2019", "5", ""⟩, "section 5"⟩,
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "6", "(2)"⟩, ⟨"transgender-persons-protection-of-rights-act-2019", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "6", "(3)"⟩, ⟨"transgender-persons-protection-of-rights-act-2019", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "6", "(4)"⟩, ⟨"transgender-persons-protection-of-rights-act-2019", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "7", "(1)"⟩, ⟨"transgender-persons-protection-of-rights-act-2019", "6", "(1)"⟩, "sub-section (1) of section 6"⟩,
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "7", "(2)"⟩, ⟨"transgender-persons-protection-of-rights-act-2019", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "22", "(2)(a)"⟩, ⟨"transgender-persons-protection-of-rights-act-2019", "5", ""⟩, "section 5"⟩,
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "22", "(2)(b)"⟩, ⟨"transgender-persons-protection-of-rights-act-2019", "6", "(1)"⟩, "sub-section (1) of section 6"⟩,
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "22", "(2)(c)"⟩, ⟨"transgender-persons-protection-of-rights-act-2019", "22", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "22", "(2)(c)"⟩, ⟨"transgender-persons-protection-of-rights-act-2019", "7", "(1A)"⟩, "sub-section (1A), of section 7"⟩,
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "22", "(2)(d)"⟩, ⟨"transgender-persons-protection-of-rights-act-2019", "7", "(2)"⟩, "sub-section (2) of section 7"⟩,
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "22", "(2)(f)"⟩, ⟨"transgender-persons-protection-of-rights-act-2019", "10", ""⟩, "section 10"⟩,
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "22", "(3)"⟩, ⟨"transgender-persons-protection-of-rights-act-2019", "22", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "22", "(4)"⟩, ⟨"transgender-persons-protection-of-rights-act-2019", "22", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"transgender-persons-protection-of-rights-act-2019", "23", "(2)"⟩, ⟨"transgender-persons-protection-of-rights-act-2019", "18", ""⟩, "section 18"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.TransgenderPersonsProtectionOfRightsAct2019
