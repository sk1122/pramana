import IndiaLaw.Corpus.R.BillsOfLadingAct2025

namespace IndiaLaw.Corpus.R.BillsOfLadingAct2025
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"bills-of-lading-act-2025", "4", "(2)"⟩, ⟨"bills-of-lading-act-2025", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bills-of-lading-act-2025", "6", "(2)"⟩, ⟨"bills-of-lading-act-2025", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bills-of-lading-act-2025", "6", "(3)"⟩, ⟨"bills-of-lading-act-2025", "6", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bills-of-lading-act-2025", "6", "(3)"⟩, ⟨"general-clauses-act-1897", "6", ""⟩, "section 6 of the General Clauses Act, 1897"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.BillsOfLadingAct2025
