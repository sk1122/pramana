import IndiaLaw.Corpus.R.PetroleumAct1934

namespace IndiaLaw.Corpus.R.PetroleumAct1934
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"petroleum-act-1934", "2", "(d)"⟩, ⟨"petroleum-act-1934", "2", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"petroleum-act-1934", "3", "(1)"⟩, ⟨"petroleum-act-1934", "4", ""⟩, "section 4"⟩,
  ⟨⟨"petroleum-act-1934", "3", "(2)"⟩, ⟨"petroleum-act-1934", "4", ""⟩, "section 4"⟩,
  ⟨⟨"petroleum-act-1934", "5", "(1)"⟩, ⟨"petroleum-act-1934", "5", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"petroleum-act-1934", "6", "(a)"⟩, ⟨"petroleum-act-1934", "3", ""⟩, "section (3)"⟩,
  ⟨⟨"petroleum-act-1934", "7", "(i)"⟩, ⟨"petroleum-act-1934", "4", ""⟩, "section 4"⟩,
  ⟨⟨"petroleum-act-1934", "9", "(1)(a)"⟩, ⟨"petroleum-act-1934", "9", "(1)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"petroleum-act-1934", "15", "(2)"⟩, ⟨"petroleum-act-1934", "21", ""⟩, "section 21"⟩,
  ⟨⟨"petroleum-act-1934", "16", "(1)"⟩, ⟨"petroleum-act-1934", "15", ""⟩, "section 15"⟩,
  ⟨⟨"petroleum-act-1934", "18", ""⟩, ⟨"petroleum-act-1934", "16", ""⟩, "section 16"⟩,
  ⟨⟨"petroleum-act-1934", "18", ""⟩, ⟨"petroleum-act-1934", "21", ""⟩, "section 21"⟩,
  ⟨⟨"petroleum-act-1934", "20", "(1)"⟩, ⟨"petroleum-act-1934", "14", ""⟩, "section 14"⟩,
  ⟨⟨"petroleum-act-1934", "20", "(3)"⟩, ⟨"petroleum-act-1934", "19", ""⟩, "section 19"⟩,
  ⟨⟨"petroleum-act-1934", "21", "(j)"⟩, ⟨"petroleum-act-1934", "20", ""⟩, "section 20"⟩,
  ⟨⟨"petroleum-act-1934", "22", ""⟩, ⟨"petroleum-act-1934", "21", ""⟩, "section 21"⟩,
  ⟨⟨"petroleum-act-1934", "23", "(1)(a)"⟩, ⟨"petroleum-act-1934", "4", ""⟩, "section 4 or section 5"⟩,
  ⟨⟨"petroleum-act-1934", "23", "(1)(a)"⟩, ⟨"petroleum-act-1934", "5", ""⟩, "section 4 or section 5"⟩,
  ⟨⟨"petroleum-act-1934", "23", "(1)(a)"⟩, ⟨"petroleum-act-1934", "13", ""⟩, "section 13"⟩,
  ⟨⟨"petroleum-act-1934", "23", "(1)(a)"⟩, ⟨"petroleum-act-1934", "14", ""⟩, "section 14"⟩,
  ⟨⟨"petroleum-act-1934", "23", "(1)(a)"⟩, ⟨"petroleum-act-1934", "27", ""⟩, "section 27"⟩,
  ⟨⟨"petroleum-act-1934", "23", "(2)"⟩, ⟨"petroleum-act-1934", "23", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"petroleum-act-1934", "24", "(1)"⟩, ⟨"petroleum-act-1934", "23", "(1)(a)"⟩, "clause (a) or clause (b) or clause (c) of sub-section (1) of section 23"⟩,
  ⟨⟨"petroleum-act-1934", "26", "(3)"⟩, ⟨"petroleum-act-1934", "26", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"petroleum-act-1934", "28", "(1)"⟩, ⟨"petroleum-act-1934", "28", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PetroleumAct1934
