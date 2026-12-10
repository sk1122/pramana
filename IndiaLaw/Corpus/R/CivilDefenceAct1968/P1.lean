import IndiaLaw.Corpus.R.CivilDefenceAct1968

namespace IndiaLaw.Corpus.R.CivilDefenceAct1968
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"civil-defence-act-1968", "2", "(b)"⟩, ⟨"civil-defence-act-1968", "4", "(1)"⟩, "sub-section (1) of section 4"⟩,
  ⟨⟨"civil-defence-act-1968", "2", "(g)"⟩, ⟨"disaster-management-act-2005", "2", "(d)"⟩, "clause (d) of section 2 of the Disaster Management Act, 2005"⟩,
  ⟨⟨"civil-defence-act-1968", "2", "(h)"⟩, ⟨"disaster-management-act-2005", "2", "(e)"⟩, "clause (e) of section 2 of the Disaster Management Act, 2005"⟩,
  ⟨⟨"civil-defence-act-1968", "3", "(1)(w)(ii)"⟩, ⟨"civil-defence-act-1968", "3", "(1)(w)(i)"⟩, "sub-clause (i)"⟩,
  ⟨⟨"civil-defence-act-1968", "3", "(2)"⟩, ⟨"civil-defence-act-1968", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"civil-defence-act-1968", "3", "(3)"⟩, ⟨"civil-defence-act-1968", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"civil-defence-act-1968", "7", ""⟩, ⟨"civil-defence-act-1968", "6", ""⟩, "section 6"⟩,
  ⟨⟨"civil-defence-act-1968", "11", "(1)"⟩, ⟨"civil-defence-act-1968", "8", "(2)"⟩, "sub-section (2) of section 8"⟩,
  ⟨⟨"civil-defence-act-1968", "11A", "(1)"⟩, ⟨"civil-defence-act-1968", "11", "(1)"⟩, "sub-sections (1) and (2) of section 11"⟩,
  ⟨⟨"civil-defence-act-1968", "11A", "(1)"⟩, ⟨"civil-defence-act-1968", "11", "(2)"⟩, "sub-sections (1) and (2) of section 11"⟩,
  ⟨⟨"civil-defence-act-1968", "11A", "(2)"⟩, ⟨"civil-defence-act-1968", "11A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"civil-defence-act-1968", "11A", "(5)"⟩, ⟨"civil-defence-act-1968", "11A", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"civil-defence-act-1968", "11A", "(6)"⟩, ⟨"civil-defence-act-1968", "11A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"civil-defence-act-1968", "11A", "(6)"⟩, ⟨"civil-defence-act-1968", "11A", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"civil-defence-act-1968", "16B", ""⟩, ⟨"civil-defence-act-1968", "16A", ""⟩, "section 16A"⟩,
  ⟨⟨"civil-defence-act-1968", "19A", "(2)(a)"⟩, ⟨"civil-defence-act-1968", "11A", "(1)"⟩, "sub-section (1) of section 11A"⟩,
  ⟨⟨"civil-defence-act-1968", "19A", "(2)(b)"⟩, ⟨"civil-defence-act-1968", "11A", "(2)"⟩, "sub-section (2) of section 11A"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CivilDefenceAct1968
