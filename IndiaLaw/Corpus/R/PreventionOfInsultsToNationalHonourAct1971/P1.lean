import IndiaLaw.Corpus.R.PreventionOfInsultsToNationalHonourAct1971

namespace IndiaLaw.Corpus.R.PreventionOfInsultsToNationalHonourAct1971
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"prevention-of-insults-to-national-honour-act-1971", "3A", ""⟩, ⟨"prevention-of-insults-to-national-honour-act-1971", "2", ""⟩, "section 2 or section 3"⟩,
  ⟨⟨"prevention-of-insults-to-national-honour-act-1971", "3A", ""⟩, ⟨"prevention-of-insults-to-national-honour-act-1971", "3", ""⟩, "section 2 or section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PreventionOfInsultsToNationalHonourAct1971
