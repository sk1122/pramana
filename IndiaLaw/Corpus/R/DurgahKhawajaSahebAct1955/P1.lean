import IndiaLaw.Corpus.R.DurgahKhawajaSahebAct1955

namespace IndiaLaw.Corpus.R.DurgahKhawajaSahebAct1955
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"durgah-khawaja-saheb-act-1955", "2", "(b)"⟩, ⟨"durgah-khawaja-saheb-act-1955", "4", ""⟩, "section 4"⟩,
  ⟨⟨"durgah-khawaja-saheb-act-1955", "2", "(e)"⟩, ⟨"durgah-khawaja-saheb-act-1955", "9", ""⟩, "section 9"⟩,
  ⟨⟨"durgah-khawaja-saheb-act-1955", "13", "(5)"⟩, ⟨"durgah-khawaja-saheb-act-1955", "13", "(2)"⟩, "sub-section (2) or sub-section (4)"⟩,
  ⟨⟨"durgah-khawaja-saheb-act-1955", "13", "(5)"⟩, ⟨"durgah-khawaja-saheb-act-1955", "13", "(4)"⟩, "sub-section (2) or sub-section (4)"⟩,
  ⟨⟨"durgah-khawaja-saheb-act-1955", "14", "(2)"⟩, ⟨"durgah-khawaja-saheb-act-1955", "14", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"durgah-khawaja-saheb-act-1955", "16", "(2)"⟩, ⟨"durgah-khawaja-saheb-act-1955", "16", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"durgah-khawaja-saheb-act-1955", "20", "(6)"⟩, ⟨"durgah-khawaja-saheb-act-1955", "20", "(5)"⟩, "sub-section (5)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DurgahKhawajaSahebAct1955
