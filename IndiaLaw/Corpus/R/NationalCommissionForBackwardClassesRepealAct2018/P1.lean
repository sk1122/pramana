import IndiaLaw.Corpus.R.NationalCommissionForBackwardClassesRepealAct2018

namespace IndiaLaw.Corpus.R.NationalCommissionForBackwardClassesRepealAct2018
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"national-commission-for-backward-classes-repeal-act-2018", "2", "(3)"⟩, ⟨"national-commission-for-backward-classes-repeal-act-2018", "2", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"national-commission-for-backward-classes-repeal-act-2018", "2", "(3)"⟩, ⟨"general-clauses-act-1897", "6", ""⟩, "section 6 of the General Clauses Act, 1897"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NationalCommissionForBackwardClassesRepealAct2018
