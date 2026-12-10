import IndiaLaw.Corpus.R.ReligiousInstitutionsPreventionOfMisuseAct1988

namespace IndiaLaw.Corpus.R.ReligiousInstitutionsPreventionOfMisuseAct1988
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"religious-institutions-prevention-of-misuse-act-1988", "7", ""⟩, ⟨"religious-institutions-prevention-of-misuse-act-1988", "3", ""⟩, "section 3, section 4, section 5 or section 6"⟩,
  ⟨⟨"religious-institutions-prevention-of-misuse-act-1988", "7", ""⟩, ⟨"religious-institutions-prevention-of-misuse-act-1988", "4", ""⟩, "section 3, section 4, section 5 or section 6"⟩,
  ⟨⟨"religious-institutions-prevention-of-misuse-act-1988", "7", ""⟩, ⟨"religious-institutions-prevention-of-misuse-act-1988", "5", ""⟩, "section 3, section 4, section 5 or section 6"⟩,
  ⟨⟨"religious-institutions-prevention-of-misuse-act-1988", "7", ""⟩, ⟨"religious-institutions-prevention-of-misuse-act-1988", "6", ""⟩, "section 3, section 4, section 5 or section 6"⟩,
  ⟨⟨"religious-institutions-prevention-of-misuse-act-1988", "8", "(3)"⟩, ⟨"religious-institutions-prevention-of-misuse-act-1988", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"religious-institutions-prevention-of-misuse-act-1988", "8", "(3)"⟩, ⟨"religious-institutions-prevention-of-misuse-act-1988", "8", "(2)"⟩, "sub-section (2)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ReligiousInstitutionsPreventionOfMisuseAct1988
