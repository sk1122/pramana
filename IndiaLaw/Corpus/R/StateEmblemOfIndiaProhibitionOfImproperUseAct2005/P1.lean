import IndiaLaw.Corpus.R.StateEmblemOfIndiaProhibitionOfImproperUseAct2005

namespace IndiaLaw.Corpus.R.StateEmblemOfIndiaProhibitionOfImproperUseAct2005
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"state-emblem-of-india-prohibition-of-improper-use-act-2005", "7", "(1)"⟩, ⟨"state-emblem-of-india-prohibition-of-improper-use-act-2005", "3", ""⟩, "section 3"⟩,
  ⟨⟨"state-emblem-of-india-prohibition-of-improper-use-act-2005", "7", "(2)"⟩, ⟨"state-emblem-of-india-prohibition-of-improper-use-act-2005", "4", ""⟩, "section 4"⟩,
  ⟨⟨"state-emblem-of-india-prohibition-of-improper-use-act-2005", "11", "(2)(a)"⟩, ⟨"state-emblem-of-india-prohibition-of-improper-use-act-2005", "4", ""⟩, "section 4"⟩,
  ⟨⟨"state-emblem-of-india-prohibition-of-improper-use-act-2005", "11", "(2)(b)"⟩, ⟨"state-emblem-of-india-prohibition-of-improper-use-act-2005", "6", "(1)"⟩, "sub-section (1) of section 6"⟩,
  ⟨⟨"state-emblem-of-india-prohibition-of-improper-use-act-2005", "11", "(2)(c)"⟩, ⟨"state-emblem-of-india-prohibition-of-improper-use-act-2005", "6", "(2)"⟩, "sub-section (2) of section 6"⟩,
  ⟨⟨"state-emblem-of-india-prohibition-of-improper-use-act-2005", "11", "(2)(d)"⟩, ⟨"state-emblem-of-india-prohibition-of-improper-use-act-2005", "8", ""⟩, "section 8"⟩,
  ⟨⟨"state-emblem-of-india-prohibition-of-improper-use-act-2005", "11", "(3)"⟩, ⟨"state-emblem-of-india-prohibition-of-improper-use-act-2005", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.StateEmblemOfIndiaProhibitionOfImproperUseAct2005
