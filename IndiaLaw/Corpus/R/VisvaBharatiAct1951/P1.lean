import IndiaLaw.Corpus.R.VisvaBharatiAct1951

namespace IndiaLaw.Corpus.R.VisvaBharatiAct1951
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"visva-bharati-act-1951", "6", ""⟩, ⟨"visva-bharati-act-1951", "7A", ""⟩, "section 7A"⟩,
  ⟨⟨"visva-bharati-act-1951", "7A", ""⟩, ⟨"visva-bharati-act-1951", "7", ""⟩, "section 7"⟩,
  ⟨⟨"visva-bharati-act-1951", "9", "(2)"⟩, ⟨"visva-bharati-act-1951", "9", "(3)"⟩, "sub-sections (3) and (4)"⟩,
  ⟨⟨"visva-bharati-act-1951", "9", "(2)"⟩, ⟨"visva-bharati-act-1951", "9", "(4)"⟩, "sub-sections (3) and (4)"⟩,
  ⟨⟨"visva-bharati-act-1951", "9", "(4)"⟩, ⟨"visva-bharati-act-1951", "9", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"visva-bharati-act-1951", "13", "(2)"⟩, ⟨"visva-bharati-act-1951", "13", "(2A)"⟩, "sub-section (2A)"⟩,
  ⟨⟨"visva-bharati-act-1951", "17", "(2)"⟩, ⟨"visva-bharati-act-1951", "17", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"visva-bharati-act-1951", "30", "(1)"⟩, ⟨"visva-bharati-act-1951", "29", ""⟩, "section 29"⟩,
  ⟨⟨"visva-bharati-act-1951", "30", "(1)"⟩, ⟨"visva-bharati-act-1951", "29", "(e)"⟩, "clauses (e), (h), (j), (m) and (o) thereof"⟩,
  ⟨⟨"visva-bharati-act-1951", "30", "(1)"⟩, ⟨"visva-bharati-act-1951", "29", "(h)"⟩, "clauses (e), (h), (j), (m) and (o) thereof"⟩,
  ⟨⟨"visva-bharati-act-1951", "30", "(1)"⟩, ⟨"visva-bharati-act-1951", "29", "(j)"⟩, "clauses (e), (h), (j), (m) and (o) thereof"⟩,
  ⟨⟨"visva-bharati-act-1951", "30", "(1)"⟩, ⟨"visva-bharati-act-1951", "29", "(m)"⟩, "clauses (e), (h), (j), (m) and (o) thereof"⟩,
  ⟨⟨"visva-bharati-act-1951", "30", "(2)"⟩, ⟨"visva-bharati-act-1951", "30", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"visva-bharati-act-1951", "31", "(3)"⟩, ⟨"visva-bharati-act-1951", "31", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"visva-bharati-act-1951", "35", "(4)"⟩, ⟨"visva-bharati-act-1951", "35", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"visva-bharati-act-1951", "37", "(2)"⟩, ⟨"visva-bharati-act-1951", "37", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"visva-bharati-act-1951", "38", "(1)"⟩, ⟨"visva-bharati-act-1951", "37", ""⟩, "section 37"⟩,
  ⟨⟨"visva-bharati-act-1951", "38", "(2)"⟩, ⟨"visva-bharati-act-1951", "38", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"visva-bharati-act-1951", "38", "(2)"⟩, ⟨"visva-bharati-act-1951", "38", ""⟩, "section 2 thereof"⟩,
  ⟨⟨"visva-bharati-act-1951", "38", "(3)"⟩, ⟨"visva-bharati-act-1951", "38", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"visva-bharati-act-1951", "38", "(6)"⟩, ⟨"visva-bharati-act-1951", "38", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"visva-bharati-act-1951", "38A", "(2)"⟩, ⟨"visva-bharati-act-1951", "38A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"visva-bharati-act-1951", "38A", "(3)"⟩, ⟨"visva-bharati-act-1951", "38A", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"visva-bharati-act-1951", "38A", "(4)"⟩, ⟨"visva-bharati-act-1951", "38A", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"visva-bharati-act-1951", "38B", "(3)"⟩, ⟨"visva-bharati-act-1951", "38B", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"visva-bharati-act-1951", "45", ""⟩, ⟨"visva-bharati-act-1951", "7", ""⟩, "section 7"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.VisvaBharatiAct1951
