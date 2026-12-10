import IndiaLaw.Corpus.R.ShillongRifleRangeAndUmlongCantonmentsAssimilationOfLawsAct1954

namespace IndiaLaw.Corpus.R.ShillongRifleRangeAndUmlongCantonmentsAssimilationOfLawsAct1954
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"shillong-rifle-range-and-umlong-cantonments-assimilation-of-laws-act-1954", "2", "(a)"⟩, ⟨"shillong-rifle-range-and-umlong-cantonments-assimilation-of-laws-act-1954", "1", "(2)"⟩, "sub-section (2) of section 1"⟩,
  ⟨⟨"shillong-rifle-range-and-umlong-cantonments-assimilation-of-laws-act-1954", "3", "(1)"⟩, ⟨"general-clauses-act-1897", "6", ""⟩, "section 6 of the General Clauses Act, 1897"⟩,
  ⟨⟨"shillong-rifle-range-and-umlong-cantonments-assimilation-of-laws-act-1954", "4", ""⟩, ⟨"shillong-rifle-range-and-umlong-cantonments-assimilation-of-laws-act-1954", "3", ""⟩, "section 3"⟩,
  ⟨⟨"shillong-rifle-range-and-umlong-cantonments-assimilation-of-laws-act-1954", "4", ""⟩, ⟨"shillong-rifle-range-and-umlong-cantonments-assimilation-of-laws-act-1954", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ShillongRifleRangeAndUmlongCantonmentsAssimilationOfLawsAct1954
