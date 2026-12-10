import IndiaLaw.Corpus.R.RampurRazaLibraryAct1975

namespace IndiaLaw.Corpus.R.RampurRazaLibraryAct1975
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"rampur-raza-library-act-1975", "3", "(a)"⟩, ⟨"rampur-raza-library-act-1975", "4", ""⟩, "section 4"⟩,
  ⟨⟨"rampur-raza-library-act-1975", "3", "(d)"⟩, ⟨"rampur-raza-library-act-1975", "19", ""⟩, "section 19"⟩,
  ⟨⟨"rampur-raza-library-act-1975", "9", "(1)"⟩, ⟨"rampur-raza-library-act-1975", "9", "(2)"⟩, "sub-sections (2), (3) and (4)"⟩,
  ⟨⟨"rampur-raza-library-act-1975", "9", "(1)"⟩, ⟨"rampur-raza-library-act-1975", "9", "(3)"⟩, "sub-sections (2), (3) and (4)"⟩,
  ⟨⟨"rampur-raza-library-act-1975", "9", "(1)"⟩, ⟨"rampur-raza-library-act-1975", "9", "(4)"⟩, "sub-sections (2), (3) and (4)"⟩,
  ⟨⟨"rampur-raza-library-act-1975", "10", "(2)"⟩, ⟨"rampur-raza-library-act-1975", "10", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"rampur-raza-library-act-1975", "11", "(2)"⟩, ⟨"rampur-raza-library-act-1975", "11", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"rampur-raza-library-act-1975", "11", "(3)"⟩, ⟨"rampur-raza-library-act-1975", "11", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"rampur-raza-library-act-1975", "12", "(1)"⟩, ⟨"rampur-raza-library-act-1975", "12", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"rampur-raza-library-act-1975", "20", "(4)"⟩, ⟨"rampur-raza-library-act-1975", "20", "(5)"⟩, "sub-section (5)"⟩,
  ⟨⟨"rampur-raza-library-act-1975", "22", "(2)"⟩, ⟨"rampur-raza-library-act-1975", "22", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"rampur-raza-library-act-1975", "27", "(2)(a)"⟩, ⟨"rampur-raza-library-act-1975", "5", "(1)(e)"⟩, "clause (e), clause (f) or clause (h) of sub-section (1) of section 5"⟩,
  ⟨⟨"rampur-raza-library-act-1975", "27", "(2)(a)"⟩, ⟨"rampur-raza-library-act-1975", "5", "(1)(f)"⟩, "clause (e), clause (f) or clause (h) of sub-section (1) of section 5"⟩,
  ⟨⟨"rampur-raza-library-act-1975", "27", "(2)(a)"⟩, ⟨"rampur-raza-library-act-1975", "5", "(1)(h)"⟩, "clause (e), clause (f) or clause (h) of sub-section (1) of section 5"⟩,
  ⟨⟨"rampur-raza-library-act-1975", "27", "(2)(b)"⟩, ⟨"rampur-raza-library-act-1975", "10", ""⟩, "section 10"⟩,
  ⟨⟨"rampur-raza-library-act-1975", "28", "(3)"⟩, ⟨"rampur-raza-library-act-1975", "28", "(1)"⟩, "sub-sections (1) and (2)"⟩,
  ⟨⟨"rampur-raza-library-act-1975", "28", "(3)"⟩, ⟨"rampur-raza-library-act-1975", "28", "(2)"⟩, "sub-sections (1) and (2)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.RampurRazaLibraryAct1975
