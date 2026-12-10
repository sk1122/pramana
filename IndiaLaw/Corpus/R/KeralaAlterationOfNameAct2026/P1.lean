import IndiaLaw.Corpus.R.KeralaAlterationOfNameAct2026

namespace IndiaLaw.Corpus.R.KeralaAlterationOfNameAct2026
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"kerala-alteration-of-name-act-2026", "2", "(a)"⟩, ⟨"kerala-alteration-of-name-act-2026", "1", "(2)"⟩, "sub-section (2) of section 1"⟩,
  ⟨⟨"kerala-alteration-of-name-act-2026", "8", "(1)"⟩, ⟨"kerala-alteration-of-name-act-2026", "3", ""⟩, "section 3"⟩,
  ⟨⟨"kerala-alteration-of-name-act-2026", "8", "(2)"⟩, ⟨"kerala-alteration-of-name-act-2026", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"kerala-alteration-of-name-act-2026", "9", ""⟩, ⟨"kerala-alteration-of-name-act-2026", "8", ""⟩, "section 8"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.KeralaAlterationOfNameAct2026
