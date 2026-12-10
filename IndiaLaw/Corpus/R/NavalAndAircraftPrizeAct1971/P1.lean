import IndiaLaw.Corpus.R.NavalAndAircraftPrizeAct1971

namespace IndiaLaw.Corpus.R.NavalAndAircraftPrizeAct1971
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"naval-and-aircraft-prize-act-1971", "2", "(a)"⟩, ⟨"air-force-act-1950", "4", "(ii)"⟩, "clause (ii) of section 4 of the Air Force Act, 1950"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "2", "(e)"⟩, ⟨"naval-and-aircraft-prize-act-1971", "3", ""⟩, "section 3"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "3", "(4)"⟩, ⟨"naval-and-aircraft-prize-act-1971", "18", ""⟩, "section 18"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "4", "(3)"⟩, ⟨"naval-and-aircraft-prize-act-1971", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "6", "(2)"⟩, ⟨"limitation-act-1963", "5", ""⟩, "sections 5 and 12 of the Limitation Act, 1963"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "6", "(2)"⟩, ⟨"limitation-act-1963", "12", ""⟩, "sections 5 and 12 of the Limitation Act, 1963"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "6", "(2)"⟩, ⟨"naval-and-aircraft-prize-act-1971", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "7", "(2)"⟩, ⟨"naval-and-aircraft-prize-act-1971", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "7", "(2)(b)"⟩, ⟨"naval-and-aircraft-prize-act-1971", "6", ""⟩, "section 6"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "8", "(3)"⟩, ⟨"naval-and-aircraft-prize-act-1971", "8", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "10", ""⟩, ⟨"naval-and-aircraft-prize-act-1971", "8", ""⟩, "sections 8 and 9"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "10", ""⟩, ⟨"naval-and-aircraft-prize-act-1971", "9", ""⟩, "sections 8 and 9"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "13", "(1)"⟩, ⟨"naval-and-aircraft-prize-act-1971", "13", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "14", "(5)"⟩, ⟨"naval-and-aircraft-prize-act-1971", "14", "(2)"⟩, "sub-sections (2), (3) and (4)"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "14", "(5)"⟩, ⟨"naval-and-aircraft-prize-act-1971", "14", "(3)"⟩, "sub-sections (2), (3) and (4)"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "14", "(5)"⟩, ⟨"naval-and-aircraft-prize-act-1971", "14", "(4)"⟩, "sub-sections (2), (3) and (4)"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "15", ""⟩, ⟨"navy-act-1957", "63", ""⟩, "section 63, section 64, section 65, section 66 or section 67 of the Navy Act, 1957"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "15", ""⟩, ⟨"navy-act-1957", "64", ""⟩, "section 63, section 64, section 65, section 66 or section 67 of the Navy Act, 1957"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "15", ""⟩, ⟨"navy-act-1957", "65", ""⟩, "section 63, section 64, section 65, section 66 or section 67 of the Navy Act, 1957"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "15", ""⟩, ⟨"navy-act-1957", "66", ""⟩, "section 63, section 64, section 65, section 66 or section 67 of the Navy Act, 1957"⟩,
  ⟨⟨"naval-and-aircraft-prize-act-1971", "15", ""⟩, ⟨"navy-act-1957", "67", ""⟩, "section 63, section 64, section 65, section 66 or section 67 of the Navy Act, 1957"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NavalAndAircraftPrizeAct1971
