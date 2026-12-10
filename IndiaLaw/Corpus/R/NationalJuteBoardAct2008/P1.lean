import IndiaLaw.Corpus.R.NationalJuteBoardAct2008

namespace IndiaLaw.Corpus.R.NationalJuteBoardAct2008
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"national-jute-board-act-2008", "2", "(a)"⟩, ⟨"national-jute-board-act-2008", "3", ""⟩, "section 3"⟩,
  ⟨⟨"national-jute-board-act-2008", "2", "(b)"⟩, ⟨"national-jute-board-act-2008", "3", ""⟩, "section 3"⟩,
  ⟨⟨"national-jute-board-act-2008", "3", "(4)(j)"⟩, ⟨"micro-small-and-medium-enterprises-development-act-2006", "2", "(g)"⟩, "clause (g), clause (h) and clause (m) of section 2 of the Micro, Small and Medium Enterprises Development Act, 2006"⟩,
  ⟨⟨"national-jute-board-act-2008", "3", "(4)(j)"⟩, ⟨"micro-small-and-medium-enterprises-development-act-2006", "2", "(h)"⟩, "clause (g), clause (h) and clause (m) of section 2 of the Micro, Small and Medium Enterprises Development Act, 2006"⟩,
  ⟨⟨"national-jute-board-act-2008", "3", "(4)(j)"⟩, ⟨"micro-small-and-medium-enterprises-development-act-2006", "2", "(m)"⟩, "clause (g), clause (h) and clause (m) of section 2 of the Micro, Small and Medium Enterprises Development Act, 2006"⟩,
  ⟨⟨"national-jute-board-act-2008", "6", "(1)"⟩, ⟨"national-jute-board-act-2008", "3", ""⟩, "section 3"⟩,
  ⟨⟨"national-jute-board-act-2008", "6", "(2)"⟩, ⟨"national-jute-board-act-2008", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-jute-board-act-2008", "9", "(3)"⟩, ⟨"national-jute-board-act-2008", "6", ""⟩, "section 6"⟩,
  ⟨⟨"national-jute-board-act-2008", "11", "(2)"⟩, ⟨"national-jute-board-act-2008", "11", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-jute-board-act-2008", "11", "(3)"⟩, ⟨"national-jute-board-act-2008", "11", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"national-jute-board-act-2008", "11", "(7)"⟩, ⟨"national-jute-board-act-2008", "11", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"national-jute-board-act-2008", "13", "(2)(b)"⟩, ⟨"national-jute-board-act-2008", "13", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"national-jute-board-act-2008", "13", "(3)"⟩, ⟨"national-jute-board-act-2008", "13", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-jute-board-act-2008", "13", "(3)"⟩, ⟨"national-jute-board-act-2008", "13", "(2)(a)"⟩, "clause (a) of sub-section (2)"⟩,
  ⟨⟨"national-jute-board-act-2008", "13", "(4)"⟩, ⟨"national-jute-board-act-2008", "13", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-jute-board-act-2008", "21", "(2)(a)"⟩, ⟨"national-jute-board-act-2008", "3", "(5)"⟩, "sub-section (5) of section 3"⟩,
  ⟨⟨"national-jute-board-act-2008", "21", "(2)(b)"⟩, ⟨"national-jute-board-act-2008", "3", "(7)"⟩, "sub-section (7) of section 3"⟩,
  ⟨⟨"national-jute-board-act-2008", "21", "(2)(c)"⟩, ⟨"national-jute-board-act-2008", "3", "(8)"⟩, "sub-section (8) of section 3"⟩,
  ⟨⟨"national-jute-board-act-2008", "21", "(2)(d)"⟩, ⟨"national-jute-board-act-2008", "15", ""⟩, "section 15"⟩,
  ⟨⟨"national-jute-board-act-2008", "21", "(2)(e)"⟩, ⟨"national-jute-board-act-2008", "16", ""⟩, "section 16"⟩,
  ⟨⟨"national-jute-board-act-2008", "21", "(2)(f)"⟩, ⟨"national-jute-board-act-2008", "17", ""⟩, "section 17"⟩,
  ⟨⟨"national-jute-board-act-2008", "22", "(2)(a)"⟩, ⟨"national-jute-board-act-2008", "3", "(9)"⟩, "sub-section (9) of section 3"⟩,
  ⟨⟨"national-jute-board-act-2008", "22", "(2)(a)"⟩, ⟨"national-jute-board-act-2008", "4", ""⟩, "section 4"⟩,
  ⟨⟨"national-jute-board-act-2008", "24", "(2)"⟩, ⟨"national-jute-board-act-2008", "24", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-jute-board-act-2008", "25", "(a)"⟩, ⟨"national-jute-board-act-2008", "3", ""⟩, "section 3"⟩,
  ⟨⟨"national-jute-board-act-2008", "25", "(b)"⟩, ⟨"national-jute-board-act-2008", "4", ""⟩, "section 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NationalJuteBoardAct2008
