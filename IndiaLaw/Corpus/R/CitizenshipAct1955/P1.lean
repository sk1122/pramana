import IndiaLaw.Corpus.R.CitizenshipAct1955

namespace IndiaLaw.Corpus.R.CitizenshipAct1955
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"citizenship-act-1955", "6B", "(2)"⟩, ⟨"citizenship-act-1955", "6B", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(1)(a)(i)"⟩, ⟨"citizenship-act-1955", "6B", "(1)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(3)"⟩, ⟨"citizenship-act-1955", "6B", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(1)"⟩, ⟨"citizenship-act-1955", "6B", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(2)(f)"⟩, ⟨"representation-of-the-people-act-1950", "16", ""⟩, "section 16 of the Representation of the People Act, 1950"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(2)(g)"⟩, ⟨"representation-of-the-people-act-1951", "3", ""⟩, "sections 3 and 4 of the Representation of the People Act, 1951"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(2)(g)"⟩, ⟨"representation-of-the-people-act-1951", "4", ""⟩, "sections 3 and 4 of the Representation of the People Act, 1951"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(2)(h)"⟩, ⟨"representation-of-the-people-act-1951", "5", ""⟩, "sections 5, 5A and section 6 of the Representation of the People Act, 1951"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(2)(h)"⟩, ⟨"representation-of-the-people-act-1951", "5A", ""⟩, "sections 5, 5A and section 6 of the Representation of the People Act, 1951"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(2)(h)"⟩, ⟨"representation-of-the-people-act-1951", "6", ""⟩, "sections 5, 5A and section 6 of the Representation of the People Act, 1951"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(5)"⟩, ⟨"citizenship-act-1955", "6B", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(3)"⟩, ⟨"registration-of-births-and-deaths-act-1969", "3", "(1)"⟩, "sub-section (1) of section 3 of the Registration of Births and Deaths Act, 1969"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(2)(eei)"⟩, ⟨"citizenship-act-1955", "6B", "(1)"⟩, "sub-section (1) of section 6B"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(3)"⟩, ⟨"citizenship-act-1955", "6B", "(2)(ia)"⟩, "clause (ia) of sub-section (2)"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(4)(f)(i)"⟩, ⟨"citizenship-act-1955", "6B", "(4)(c)"⟩, "clause (c)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CitizenshipAct1955
