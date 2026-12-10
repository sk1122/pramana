import IndiaLaw.Corpus.R.RiverBoardsAct1956

namespace IndiaLaw.Corpus.R.RiverBoardsAct1956
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"river-boards-act-1956", "3", "(a)"⟩, ⟨"river-boards-act-1956", "4", ""⟩, "section 4"⟩,
  ⟨⟨"river-boards-act-1956", "4", "(2)"⟩, ⟨"river-boards-act-1956", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"river-boards-act-1956", "4", "(4)"⟩, ⟨"river-boards-act-1956", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"river-boards-act-1956", "6", "(3)"⟩, ⟨"river-boards-act-1956", "6", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"river-boards-act-1956", "11", "(2)"⟩, ⟨"river-boards-act-1956", "11", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"river-boards-act-1956", "13", ""⟩, ⟨"river-boards-act-1956", "14", "(1)"⟩, "sub-section (1) of section 14"⟩,
  ⟨⟨"river-boards-act-1956", "14", "(1)"⟩, ⟨"river-boards-act-1956", "13", ""⟩, "section 13"⟩,
  ⟨⟨"river-boards-act-1956", "15", "(1)"⟩, ⟨"river-boards-act-1956", "13", "(b)"⟩, "clause (b) of section 13"⟩,
  ⟨⟨"river-boards-act-1956", "15", "(3)"⟩, ⟨"river-boards-act-1956", "15", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"river-boards-act-1956", "27", "(2)"⟩, ⟨"river-boards-act-1956", "27", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"river-boards-act-1956", "28", "(2)(b)"⟩, ⟨"river-boards-act-1956", "13", "(a)(viii)"⟩, "sub-clause (viii) of clause (a) of section 13"⟩,
  ⟨⟨"river-boards-act-1956", "29", "(1)(c)"⟩, ⟨"river-boards-act-1956", "11", ""⟩, "section 11"⟩,
  ⟨⟨"river-boards-act-1956", "29", "(1)(d)"⟩, ⟨"river-boards-act-1956", "11", ""⟩, "section 11"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.RiverBoardsAct1956
