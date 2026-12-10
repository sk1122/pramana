import IndiaLaw.Corpus.R.SpecialProtectionGroupAct1988

namespace IndiaLaw.Corpus.R.SpecialProtectionGroupAct1988
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"special-protection-group-act-1988", "2", "(b)"⟩, ⟨"special-protection-group-act-1988", "5", "(1)"⟩, "sub-section (1) of section 5"⟩,
  ⟨⟨"special-protection-group-act-1988", "2", "(c)"⟩, ⟨"special-protection-group-act-1988", "4", ""⟩, "section 4"⟩,
  ⟨⟨"special-protection-group-act-1988", "4", "(1A)"⟩, ⟨"special-protection-group-act-1988", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"special-protection-group-act-1988", "12", "(1)"⟩, ⟨"special-protection-group-act-1988", "11", ""⟩, "section 11"⟩,
  ⟨⟨"special-protection-group-act-1988", "16", "(2)(a)"⟩, ⟨"special-protection-group-act-1988", "4", "(2)"⟩, "sub-section (2) of section 4"⟩,
  ⟨⟨"special-protection-group-act-1988", "16", "(2)(b)"⟩, ⟨"special-protection-group-act-1988", "8", ""⟩, "section 8"⟩,
  ⟨⟨"special-protection-group-act-1988", "16", "(2)(b)"⟩, ⟨"special-protection-group-act-1988", "10", "(1)"⟩, "sub-section (1) of section 10"⟩,
  ⟨⟨"special-protection-group-act-1988", "16", "(2)(b)"⟩, ⟨"special-protection-group-act-1988", "11", ""⟩, "section 11"⟩,
  ⟨⟨"special-protection-group-act-1988", "16", "(2)(d)"⟩, ⟨"special-protection-group-act-1988", "10", "(2)"⟩, "sub-section (2) of section 10"⟩,
  ⟨⟨"special-protection-group-act-1988", "16", "(2)(e)"⟩, ⟨"special-protection-group-act-1988", "12", "(2)"⟩, "sub-section (2) of section 12"⟩,
  ⟨⟨"special-protection-group-act-1988", "17", ""⟩, ⟨"special-protection-group-act-1988", "13", ""⟩, "section 13"⟩,
  ⟨⟨"special-protection-group-act-1988", "17", ""⟩, ⟨"special-protection-group-act-1988", "16", ""⟩, "section 16"⟩,
  ⟨⟨"special-protection-group-act-1988", "18", "(3)"⟩, ⟨"special-protection-group-act-1988", "18", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SpecialProtectionGroupAct1988
