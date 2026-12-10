import IndiaLaw.Corpus.R.CentralReservePoliceForceAct1949

namespace IndiaLaw.Corpus.R.CentralReservePoliceForceAct1949
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"central-reserve-police-force-act-1949", "2", "(d)"⟩, ⟨"central-reserve-police-force-act-1949", "1", ""⟩, "sections 1, 3, 6, 7, 16, 17, 18 and 19"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "2", "(d)"⟩, ⟨"central-reserve-police-force-act-1949", "3", ""⟩, "sections 1, 3, 6, 7, 16, 17, 18 and 19"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "2", "(d)"⟩, ⟨"central-reserve-police-force-act-1949", "6", ""⟩, "sections 1, 3, 6, 7, 16, 17, 18 and 19"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "2", "(d)"⟩, ⟨"central-reserve-police-force-act-1949", "7", ""⟩, "sections 1, 3, 6, 7, 16, 17, 18 and 19"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "2", "(d)"⟩, ⟨"central-reserve-police-force-act-1949", "16", ""⟩, "sections 1, 3, 6, 7, 16, 17, 18 and 19"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "2", "(d)"⟩, ⟨"central-reserve-police-force-act-1949", "17", ""⟩, "sections 1, 3, 6, 7, 16, 17, 18 and 19"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "2", "(d)"⟩, ⟨"central-reserve-police-force-act-1949", "18", ""⟩, "sections 1, 3, 6, 7, 16, 17, 18 and 19"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "2", "(d)"⟩, ⟨"central-reserve-police-force-act-1949", "19", ""⟩, "sections 1, 3, 6, 7, 16, 17, 18 and 19"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "5", ""⟩, ⟨"central-reserve-police-force-act-1949", "4", "(1)"⟩, "sub-section (1) of section 4"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "10", "(p)"⟩, ⟨"central-reserve-police-force-act-1949", "9", ""⟩, "section 9"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "11", "(2)"⟩, ⟨"central-reserve-police-force-act-1949", "11", "(1)(c)"⟩, "clause (c) or clause (d) of sub-section (1)"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "11", "(2)"⟩, ⟨"central-reserve-police-force-act-1949", "11", "(1)(d)"⟩, "clause (c) or clause (d) of sub-section (1)"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "11", "(4)"⟩, ⟨"central-reserve-police-force-act-1949", "11", "(3)(b)"⟩, "clause (b) of sub-section (3)"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "13", "(a)"⟩, ⟨"central-reserve-police-force-act-1949", "11", ""⟩, "section 11"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "13", "(d)"⟩, ⟨"central-reserve-police-force-act-1949", "11", ""⟩, "section 11"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "15", "(1)"⟩, ⟨"central-reserve-police-force-act-1949", "9", ""⟩, "section 9 or section 10"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "15", "(1)"⟩, ⟨"central-reserve-police-force-act-1949", "10", ""⟩, "section 9 or section 10"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "15", "(2)"⟩, ⟨"central-reserve-police-force-act-1949", "15", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "18", "(2)(d)"⟩, ⟨"central-reserve-police-force-act-1949", "11", ""⟩, "section 11"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "18", "(2)(d)"⟩, ⟨"central-reserve-police-force-act-1949", "13", ""⟩, "section 13"⟩,
  ⟨⟨"central-reserve-police-force-act-1949", "19", ""⟩, ⟨"central-reserve-police-force-act-1949", "5", ""⟩, "section 5"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CentralReservePoliceForceAct1949
