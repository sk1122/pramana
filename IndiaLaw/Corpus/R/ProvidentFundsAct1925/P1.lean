import IndiaLaw.Corpus.R.ProvidentFundsAct1925

namespace IndiaLaw.Corpus.R.ProvidentFundsAct1925
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"provident-funds-act-1925", "4", "(1)"⟩, ⟨"provident-funds-act-1925", "3", ""⟩, "section 3"⟩,
  ⟨⟨"provident-funds-act-1925", "4", "(2)"⟩, ⟨"provident-funds-act-1925", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"provident-funds-act-1925", "6A", "(5)"⟩, ⟨"provident-funds-act-1925", "6A", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"provident-funds-act-1925", "6A", "(8)"⟩, ⟨"provident-funds-act-1925", "7", ""⟩, "section (7)"⟩,
  ⟨⟨"provident-funds-act-1925", "8", "(1)"⟩, ⟨"provident-funds-act-1925", "6A", ""⟩, "section 6A"⟩,
  ⟨⟨"provident-funds-act-1925", "8", "(1)"⟩, ⟨"provident-funds-act-1925", "6", ""⟩, "section 6"⟩,
  ⟨⟨"provident-funds-act-1925", "9", ""⟩, ⟨"provident-funds-act-1925", "4", ""⟩, "section 4 or section 5"⟩,
  ⟨⟨"provident-funds-act-1925", "9", ""⟩, ⟨"provident-funds-act-1925", "5", ""⟩, "section 4 or section 5"⟩,
  ⟨⟨"provident-funds-act-1925", "9", ""⟩, ⟨"provident-funds-act-1925", "1", ""⟩, "sub-section (2) of section 8 1"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ProvidentFundsAct1925
