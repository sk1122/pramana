import IndiaLaw.Corpus.R.OfficialLanguagesAct1963

namespace IndiaLaw.Corpus.R.OfficialLanguagesAct1963
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"official-languages-act-1963", "1", "(2)"⟩, ⟨"official-languages-act-1963", "3", ""⟩, "Section 3"⟩,
  ⟨⟨"official-languages-act-1963", "2", "(a)"⟩, ⟨"official-languages-act-1963", "3", ""⟩, "section 3"⟩,
  ⟨⟨"official-languages-act-1963", "3", "(2)"⟩, ⟨"official-languages-act-1963", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"official-languages-act-1963", "3", "(3)"⟩, ⟨"official-languages-act-1963", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"official-languages-act-1963", "3", "(4)"⟩, ⟨"official-languages-act-1963", "3", "(1)"⟩, "sub-section (1) or sub-section (2) or sub-section (3)"⟩,
  ⟨⟨"official-languages-act-1963", "3", "(4)"⟩, ⟨"official-languages-act-1963", "3", "(2)"⟩, "sub-section (1) or sub-section (2) or sub-section (3)"⟩,
  ⟨⟨"official-languages-act-1963", "3", "(4)"⟩, ⟨"official-languages-act-1963", "3", "(3)"⟩, "sub-section (1) or sub-section (2) or sub-section (3)"⟩,
  ⟨⟨"official-languages-act-1963", "3", "(4)"⟩, ⟨"official-languages-act-1963", "8", ""⟩, "section 8"⟩,
  ⟨⟨"official-languages-act-1963", "3", "(5)"⟩, ⟨"official-languages-act-1963", "3", "(1)(a)"⟩, "clause (a) of sub-section (1)"⟩,
  ⟨⟨"official-languages-act-1963", "3", "(5)"⟩, ⟨"official-languages-act-1963", "3", "(2)"⟩, "sub-section (2), sub-section (3) and sub-section (4)"⟩,
  ⟨⟨"official-languages-act-1963", "3", "(5)"⟩, ⟨"official-languages-act-1963", "3", "(3)"⟩, "sub-section (2), sub-section (3) and sub-section (4)"⟩,
  ⟨⟨"official-languages-act-1963", "3", "(5)"⟩, ⟨"official-languages-act-1963", "3", "(4)"⟩, "sub-section (2), sub-section (3) and sub-section (4)"⟩,
  ⟨⟨"official-languages-act-1963", "4", "(1)"⟩, ⟨"official-languages-act-1963", "3", ""⟩, "section 3"⟩,
  ⟨⟨"official-languages-act-1963", "4", "(4)"⟩, ⟨"official-languages-act-1963", "4", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"official-languages-act-1963", "4", "(4)"⟩, ⟨"official-languages-act-1963", "3", ""⟩, "section 3"⟩,
  ⟨⟨"official-languages-act-1963", "8", "(2)"⟩, ⟨"official-languages-act-1963", "8", "(1)"⟩, "clause (1) thereof"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.OfficialLanguagesAct1963
