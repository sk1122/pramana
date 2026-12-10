import IndiaLaw.Corpus.R.NationalCommissionForSafaiKaramcharisAct1993

namespace IndiaLaw.Corpus.R.NationalCommissionForSafaiKaramcharisAct1993
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"national-commission-for-safai-karamcharis-act-1993", "1", "(4)"⟩, ⟨"general-clauses-act-1897", "6", ""⟩, "section 6 of the General Clauses Act, 1897"⟩,
  ⟨⟨"national-commission-for-safai-karamcharis-act-1993", "2", "(b)"⟩, ⟨"national-commission-for-safai-karamcharis-act-1993", "3", ""⟩, "section 3"⟩,
  ⟨⟨"national-commission-for-safai-karamcharis-act-1993", "4", "(1A)"⟩, ⟨"national-commission-for-safai-karamcharis-act-1993", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-commission-for-safai-karamcharis-act-1993", "4", "(4)"⟩, ⟨"national-commission-for-safai-karamcharis-act-1993", "4", "(2)"⟩, "sub-section (2) or sub-section (3)"⟩,
  ⟨⟨"national-commission-for-safai-karamcharis-act-1993", "4", "(4)"⟩, ⟨"national-commission-for-safai-karamcharis-act-1993", "4", "(3)"⟩, "sub-section (2) or sub-section (3)"⟩,
  ⟨⟨"national-commission-for-safai-karamcharis-act-1993", "8", "(2)"⟩, ⟨"national-commission-for-safai-karamcharis-act-1993", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-commission-for-safai-karamcharis-act-1993", "15", "(2)(a)"⟩, ⟨"national-commission-for-safai-karamcharis-act-1993", "4", "(5)"⟩, "sub-section (5) of section 4"⟩,
  ⟨⟨"national-commission-for-safai-karamcharis-act-1993", "15", "(2)(a)"⟩, ⟨"national-commission-for-safai-karamcharis-act-1993", "5", "(2)"⟩, "sub-section (2) of section5"⟩,
  ⟨⟨"national-commission-for-safai-karamcharis-act-1993", "15", "(2)(b)"⟩, ⟨"national-commission-for-safai-karamcharis-act-1993", "11", ""⟩, "section 11"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NationalCommissionForSafaiKaramcharisAct1993
