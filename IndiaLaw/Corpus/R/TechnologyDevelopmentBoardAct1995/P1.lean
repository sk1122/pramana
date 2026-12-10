import IndiaLaw.Corpus.R.TechnologyDevelopmentBoardAct1995

namespace IndiaLaw.Corpus.R.TechnologyDevelopmentBoardAct1995
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"technology-development-board-act-1995", "2", "(a)"⟩, ⟨"technology-development-board-act-1995", "3", "(1)"⟩, "sub-section (1) of section 3"⟩,
  ⟨⟨"technology-development-board-act-1995", "2", "(c)"⟩, ⟨"technology-development-board-act-1995", "9", "(1)"⟩, "sub-section (1) of section 9"⟩,
  ⟨⟨"technology-development-board-act-1995", "2", "(f)"⟩, ⟨"technology-development-board-act-1995", "4", "(1)"⟩, "sub-section (1) of section 4"⟩,
  ⟨⟨"technology-development-board-act-1995", "5", "(2)"⟩, ⟨"technology-development-board-act-1995", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"technology-development-board-act-1995", "7", "(1)"⟩, ⟨"technology-development-board-act-1995", "6", ""⟩, "section 6"⟩,
  ⟨⟨"technology-development-board-act-1995", "9", "(1)(a)"⟩, ⟨"technology-development-board-act-1995", "8", ""⟩, "section 8"⟩,
  ⟨⟨"technology-development-board-act-1995", "15", "(2)"⟩, ⟨"technology-development-board-act-1995", "1", ""⟩, "section (1)"⟩,
  ⟨⟨"technology-development-board-act-1995", "17", "(2)"⟩, ⟨"technology-development-board-act-1995", "17", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"technology-development-board-act-1995", "17", "(2)(b)"⟩, ⟨"technology-development-board-act-1995", "3", ""⟩, "section (3)"⟩,
  ⟨⟨"technology-development-board-act-1995", "17", "(2)(b)"⟩, ⟨"technology-development-board-act-1995", "17", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"technology-development-board-act-1995", "17", "(3)"⟩, ⟨"technology-development-board-act-1995", "1", ""⟩, "section (1)"⟩,
  ⟨⟨"technology-development-board-act-1995", "17", "(3)"⟩, ⟨"technology-development-board-act-1995", "17", "(2)(a)"⟩, "clause (a) of sub-section (2)"⟩,
  ⟨⟨"technology-development-board-act-1995", "17", "(4)"⟩, ⟨"technology-development-board-act-1995", "17", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"technology-development-board-act-1995", "18", ""⟩, ⟨"technology-development-board-act-1995", "22", ""⟩, "section 22"⟩,
  ⟨⟨"technology-development-board-act-1995", "21", "(2)(b)"⟩, ⟨"technology-development-board-act-1995", "3", "(4)"⟩, "sub-section (4) of section 3"⟩,
  ⟨⟨"technology-development-board-act-1995", "21", "(2)(c)"⟩, ⟨"technology-development-board-act-1995", "3", "(5)"⟩, "sub-section (5) of section 3"⟩,
  ⟨⟨"technology-development-board-act-1995", "21", "(2)(d)"⟩, ⟨"technology-development-board-act-1995", "5", "(1)"⟩, "sub-section (1) of section 5"⟩,
  ⟨⟨"technology-development-board-act-1995", "21", "(2)(e)"⟩, ⟨"technology-development-board-act-1995", "7", "(1)"⟩, "sub-section (1) of section 7"⟩,
  ⟨⟨"technology-development-board-act-1995", "21", "(2)(f)"⟩, ⟨"technology-development-board-act-1995", "11", ""⟩, "section 11"⟩,
  ⟨⟨"technology-development-board-act-1995", "21", "(2)(f)"⟩, ⟨"technology-development-board-act-1995", "12", ""⟩, "section 12"⟩,
  ⟨⟨"technology-development-board-act-1995", "21", "(2)(g)"⟩, ⟨"technology-development-board-act-1995", "13", "(1)"⟩, "sub-section (1) of section 13"⟩,
  ⟨⟨"technology-development-board-act-1995", "21", "(2)(g)"⟩, ⟨"technology-development-board-act-1995", "13", "(4)"⟩, "sub-section (4) of that section"⟩,
  ⟨⟨"technology-development-board-act-1995", "22", "(2)(a)"⟩, ⟨"technology-development-board-act-1995", "4", "(2)"⟩, "sub-section (2) of section 4"⟩,
  ⟨⟨"technology-development-board-act-1995", "22", "(2)(b)"⟩, ⟨"technology-development-board-act-1995", "6", "(a)"⟩, "clause (a) of section 6"⟩,
  ⟨⟨"technology-development-board-act-1995", "22", "(2)(c)"⟩, ⟨"technology-development-board-act-1995", "15", "(1)"⟩, "sub-section (1) of section 15"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.TechnologyDevelopmentBoardAct1995
