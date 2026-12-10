import IndiaLaw.Corpus.R.ProtectionOfCivilRightsAct1955

namespace IndiaLaw.Corpus.R.ProtectionOfCivilRightsAct1955
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"protection-of-civil-rights-act-1955", "3", "(a)"⟩, ⟨"protection-of-civil-rights-act-1955", "4", ""⟩, "section 4"⟩,
  ⟨⟨"protection-of-civil-rights-act-1955", "7A", "(2)"⟩, ⟨"protection-of-civil-rights-act-1955", "7A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"protection-of-civil-rights-act-1955", "8", ""⟩, ⟨"protection-of-civil-rights-act-1955", "6", ""⟩, "section 6"⟩,
  ⟨⟨"protection-of-civil-rights-act-1955", "10A", "(2)"⟩, ⟨"protection-of-civil-rights-act-1955", "10A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"protection-of-civil-rights-act-1955", "10A", "(4)"⟩, ⟨"protection-of-civil-rights-act-1955", "10A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"protection-of-civil-rights-act-1955", "14", "(2)"⟩, ⟨"protection-of-civil-rights-act-1955", "14", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"protection-of-civil-rights-act-1955", "15A", "(2)"⟩, ⟨"protection-of-civil-rights-act-1955", "15A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"protection-of-civil-rights-act-1955", "15A", "(3)"⟩, ⟨"protection-of-civil-rights-act-1955", "15A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"protection-of-civil-rights-act-1955", "17", ""⟩, ⟨"protection-of-civil-rights-act-1955", "17", ""⟩, "section 17"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ProtectionOfCivilRightsAct1955
