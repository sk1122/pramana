import IndiaLaw.Corpus.R.CityOfBombayMunicipalSupplementaryAct1888

namespace IndiaLaw.Corpus.R.CityOfBombayMunicipalSupplementaryAct1888
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"city-of-bombay-municipal-supplementary-act-1888", "2", "(2)"⟩, ⟨"city-of-bombay-municipal-supplementary-act-1888", "2", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"city-of-bombay-municipal-supplementary-act-1888", "3", "(2)"⟩, ⟨"city-of-bombay-municipal-supplementary-act-1888", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"city-of-bombay-municipal-supplementary-act-1888", "3", "(3)"⟩, ⟨"city-of-bombay-municipal-supplementary-act-1888", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"city-of-bombay-municipal-supplementary-act-1888", "4", "(2)"⟩, ⟨"city-of-bombay-municipal-supplementary-act-1888", "4", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CityOfBombayMunicipalSupplementaryAct1888
