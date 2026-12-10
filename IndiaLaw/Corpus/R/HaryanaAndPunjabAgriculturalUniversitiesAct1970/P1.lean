import IndiaLaw.Corpus.R.HaryanaAndPunjabAgriculturalUniversitiesAct1970

namespace IndiaLaw.Corpus.R.HaryanaAndPunjabAgriculturalUniversitiesAct1970
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"haryana-and-punjab-agricultural-universities-act-1970", "2", "(k)"⟩, ⟨"punjab-reorganisation-act-1966", "5", "(1)"⟩, "sub-section (1) of section 5 of the Punjab Reorganisation Act, 1966"⟩,
  ⟨⟨"haryana-and-punjab-agricultural-universities-act-1970", "4", "(1)"⟩, ⟨"haryana-and-punjab-agricultural-universities-act-1970", "3", ""⟩, "section 3"⟩,
  ⟨⟨"haryana-and-punjab-agricultural-universities-act-1970", "4", "(2)"⟩, ⟨"haryana-and-punjab-agricultural-universities-act-1970", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"haryana-and-punjab-agricultural-universities-act-1970", "14", "(j)"⟩, ⟨"haryana-and-punjab-agricultural-universities-act-1970", "15", ""⟩, "section 15"⟩,
  ⟨⟨"haryana-and-punjab-agricultural-universities-act-1970", "15", "(4)"⟩, ⟨"haryana-and-punjab-agricultural-universities-act-1970", "15", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"haryana-and-punjab-agricultural-universities-act-1970", "15", "(5)"⟩, ⟨"haryana-and-punjab-agricultural-universities-act-1970", "15", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"haryana-and-punjab-agricultural-universities-act-1970", "15", "(7)"⟩, ⟨"haryana-and-punjab-agricultural-universities-act-1970", "15", "(6)"⟩, "sub-section (6)"⟩,
  ⟨⟨"haryana-and-punjab-agricultural-universities-act-1970", "23", "(4)"⟩, ⟨"haryana-and-punjab-agricultural-universities-act-1970", "23", "(3)(f)"⟩, "clause (f) of sub-section (3)"⟩,
  ⟨⟨"haryana-and-punjab-agricultural-universities-act-1970", "32", "(4)"⟩, ⟨"haryana-and-punjab-agricultural-universities-act-1970", "32", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"haryana-and-punjab-agricultural-universities-act-1970", "33", "(5)"⟩, ⟨"haryana-and-punjab-agricultural-universities-act-1970", "33", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"haryana-and-punjab-agricultural-universities-act-1970", "37", "(1)"⟩, ⟨"haryana-and-punjab-agricultural-universities-act-1970", "13", ""⟩, "section 13"⟩,
  ⟨⟨"haryana-and-punjab-agricultural-universities-act-1970", "39", "(3)"⟩, ⟨"haryana-and-punjab-agricultural-universities-act-1970", "39", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.HaryanaAndPunjabAgriculturalUniversitiesAct1970
