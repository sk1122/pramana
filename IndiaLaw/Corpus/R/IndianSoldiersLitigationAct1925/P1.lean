import IndiaLaw.Corpus.R.IndianSoldiersLitigationAct1925

namespace IndiaLaw.Corpus.R.IndianSoldiersLitigationAct1925
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"indian-soldiers-litigation-act-1925", "7", "(1)"⟩, ⟨"indian-soldiers-litigation-act-1925", "5", ""⟩, "section 5"⟩,
  ⟨⟨"indian-soldiers-litigation-act-1925", "8", ""⟩, ⟨"indian-soldiers-litigation-act-1925", "6", ""⟩, "section 6"⟩,
  ⟨⟨"indian-soldiers-litigation-act-1925", "9", ""⟩, ⟨"indian-soldiers-litigation-act-1925", "6", ""⟩, "section 6"⟩,
  ⟨⟨"indian-soldiers-litigation-act-1925", "9", "(a)"⟩, ⟨"indian-soldiers-litigation-act-1925", "7", ""⟩, "section 7"⟩,
  ⟨⟨"indian-soldiers-litigation-act-1925", "10", "(2)"⟩, ⟨"indian-soldiers-litigation-act-1925", "10", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indian-soldiers-litigation-act-1925", "10", "(3)"⟩, ⟨"indian-soldiers-litigation-act-1925", "10", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indian-soldiers-litigation-act-1925", "11", ""⟩, ⟨"indian-soldiers-litigation-act-1925", "10", "(2)"⟩, "sub-section (2) of section 10"⟩,
  ⟨⟨"indian-soldiers-litigation-act-1925", "12", ""⟩, ⟨"indian-soldiers-litigation-act-1925", "10", ""⟩, "section 10 or section 11"⟩,
  ⟨⟨"indian-soldiers-litigation-act-1925", "12", ""⟩, ⟨"indian-soldiers-litigation-act-1925", "11", ""⟩, "section 10 or section 11"⟩,
  ⟨⟨"indian-soldiers-litigation-act-1925", "13", "(1)(b)"⟩, ⟨"indian-soldiers-litigation-act-1925", "7", ""⟩, "section 7"⟩,
  ⟨⟨"indian-soldiers-litigation-act-1925", "14", "(1)"⟩, ⟨"indian-soldiers-litigation-act-1925", "3", ""⟩, "section 3 and section 13"⟩,
  ⟨⟨"indian-soldiers-litigation-act-1925", "14", "(1)"⟩, ⟨"indian-soldiers-litigation-act-1925", "13", ""⟩, "section 3 and section 13"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IndianSoldiersLitigationAct1925
