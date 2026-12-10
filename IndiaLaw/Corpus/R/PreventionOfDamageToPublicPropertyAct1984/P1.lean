import IndiaLaw.Corpus.R.PreventionOfDamageToPublicPropertyAct1984

namespace IndiaLaw.Corpus.R.PreventionOfDamageToPublicPropertyAct1984
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"prevention-of-damage-to-public-property-act-1984", "3", "(1)"⟩, ⟨"prevention-of-damage-to-public-property-act-1984", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"prevention-of-damage-to-public-property-act-1984", "4", ""⟩, ⟨"prevention-of-damage-to-public-property-act-1984", "3", "(1)"⟩, "sub-section (1) or sub-section (2) of section 3"⟩,
  ⟨⟨"prevention-of-damage-to-public-property-act-1984", "4", ""⟩, ⟨"prevention-of-damage-to-public-property-act-1984", "3", "(2)"⟩, "sub-section (1) or sub-section (2) of section 3"⟩,
  ⟨⟨"prevention-of-damage-to-public-property-act-1984", "5", ""⟩, ⟨"prevention-of-damage-to-public-property-act-1984", "3", ""⟩, "section 3 or section 4"⟩,
  ⟨⟨"prevention-of-damage-to-public-property-act-1984", "5", ""⟩, ⟨"prevention-of-damage-to-public-property-act-1984", "4", ""⟩, "section 3 or section 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PreventionOfDamageToPublicPropertyAct1984
