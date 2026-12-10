import IndiaLaw.Corpus.R.HindiSahityaSammelanAct1962

namespace IndiaLaw.Corpus.R.HindiSahityaSammelanAct1962
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"hindi-sahitya-sammelan-act-1962", "8", "(1)"⟩, ⟨"hindi-sahitya-sammelan-act-1962", "7", ""⟩, "section 7"⟩,
  ⟨⟨"hindi-sahitya-sammelan-act-1962", "8", "(2)"⟩, ⟨"hindi-sahitya-sammelan-act-1962", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"hindi-sahitya-sammelan-act-1962", "8", "(3)(a)"⟩, ⟨"hindi-sahitya-sammelan-act-1962", "7", ""⟩, "section 7"⟩,
  ⟨⟨"hindi-sahitya-sammelan-act-1962", "8", "(3)(c)"⟩, ⟨"hindi-sahitya-sammelan-act-1962", "4", "(4)"⟩, "sub-section (4) of section 4"⟩,
  ⟨⟨"hindi-sahitya-sammelan-act-1962", "9", "(1)"⟩, ⟨"hindi-sahitya-sammelan-act-1962", "14", ""⟩, "section 14"⟩,
  ⟨⟨"hindi-sahitya-sammelan-act-1962", "11", "(1)"⟩, ⟨"hindi-sahitya-sammelan-act-1962", "4", "(4)"⟩, "sub-section (4) of section 4"⟩,
  ⟨⟨"hindi-sahitya-sammelan-act-1962", "11", "(3)"⟩, ⟨"hindi-sahitya-sammelan-act-1962", "11", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"hindi-sahitya-sammelan-act-1962", "11", "(4)"⟩, ⟨"hindi-sahitya-sammelan-act-1962", "4", "(4)"⟩, "sub-section (4) of section 4"⟩,
  ⟨⟨"hindi-sahitya-sammelan-act-1962", "12", "(2)"⟩, ⟨"hindi-sahitya-sammelan-act-1962", "12", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"hindi-sahitya-sammelan-act-1962", "13", ""⟩, ⟨"hindi-sahitya-sammelan-act-1962", "12", ""⟩, "section 12"⟩,
  ⟨⟨"hindi-sahitya-sammelan-act-1962", "14", ""⟩, ⟨"hindi-sahitya-sammelan-act-1962", "7", ""⟩, "section 7"⟩,
  ⟨⟨"hindi-sahitya-sammelan-act-1962", "14", ""⟩, ⟨"hindi-sahitya-sammelan-act-1962", "12", ""⟩, "section 12"⟩,
  ⟨⟨"hindi-sahitya-sammelan-act-1962", "17", "(1)"⟩, ⟨"hindi-sahitya-sammelan-act-1962", "12", ""⟩, "section 12"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.HindiSahityaSammelanAct1962
