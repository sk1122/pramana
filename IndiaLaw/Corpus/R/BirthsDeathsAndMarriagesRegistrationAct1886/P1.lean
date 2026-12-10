import IndiaLaw.Corpus.R.BirthsDeathsAndMarriagesRegistrationAct1886

namespace IndiaLaw.Corpus.R.BirthsDeathsAndMarriagesRegistrationAct1886
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"births-deaths-and-marriages-registration-act-1886", "11", "(1)(a)"⟩, ⟨"births-deaths-and-marriages-registration-act-1886", "2", ""⟩, "section (2)"⟩,
  ⟨⟨"births-deaths-and-marriages-registration-act-1886", "22", "(1)"⟩, ⟨"births-deaths-and-marriages-registration-act-1886", "19", ""⟩, "section 19"⟩,
  ⟨⟨"births-deaths-and-marriages-registration-act-1886", "22", "(2)"⟩, ⟨"births-deaths-and-marriages-registration-act-1886", "22", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"births-deaths-and-marriages-registration-act-1886", "26", ""⟩, ⟨"births-deaths-and-marriages-registration-act-1886", "19", ""⟩, "section 19"⟩,
  ⟨⟨"births-deaths-and-marriages-registration-act-1886", "27", ""⟩, ⟨"births-deaths-and-marriages-registration-act-1886", "2", ""⟩, "section (2)"⟩,
  ⟨⟨"births-deaths-and-marriages-registration-act-1886", "28", "(2)"⟩, ⟨"births-deaths-and-marriages-registration-act-1886", "13", ""⟩, "section 13"⟩,
  ⟨⟨"births-deaths-and-marriages-registration-act-1886", "32", ""⟩, ⟨"births-deaths-and-marriages-registration-act-1886", "11", ""⟩, "section 11"⟩,
  ⟨⟨"births-deaths-and-marriages-registration-act-1886", "33", "(1)"⟩, ⟨"births-deaths-and-marriages-registration-act-1886", "32", ""⟩, "section 32"⟩,
  ⟨⟨"births-deaths-and-marriages-registration-act-1886", "34", "(1)"⟩, ⟨"births-deaths-and-marriages-registration-act-1886", "32", ""⟩, "section 32"⟩,
  ⟨⟨"births-deaths-and-marriages-registration-act-1886", "35A", "(1)"⟩, ⟨"births-deaths-and-marriages-registration-act-1886", "33", ""⟩, "section 33"⟩,
  ⟨⟨"births-deaths-and-marriages-registration-act-1886", "35A", "(1)"⟩, ⟨"births-deaths-and-marriages-registration-act-1886", "32", ""⟩, "section 32"⟩,
  ⟨⟨"births-deaths-and-marriages-registration-act-1886", "35A", "(2)"⟩, ⟨"births-deaths-and-marriages-registration-act-1886", "35A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"births-deaths-and-marriages-registration-act-1886", "36", "(2)(a)"⟩, ⟨"births-deaths-and-marriages-registration-act-1886", "36", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"births-deaths-and-marriages-registration-act-1886", "36", "(2)(a)"⟩, ⟨"births-deaths-and-marriages-registration-act-1886", "36", "(2)"⟩, "sub-section (2)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.BirthsDeathsAndMarriagesRegistrationAct1886
