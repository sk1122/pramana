import IndiaLaw.Corpus.R.IntelligenceOrganisationsRestrictionOfRightsAct1985

namespace IndiaLaw.Corpus.R.IntelligenceOrganisationsRestrictionOfRightsAct1985
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"intelligence-organisations-restriction-of-rights-act-1985", "4", ""⟩, ⟨"intelligence-organisations-restriction-of-rights-act-1985", "3", ""⟩, "section 3"⟩,
  ⟨⟨"intelligence-organisations-restriction-of-rights-act-1985", "5", ""⟩, ⟨"intelligence-organisations-restriction-of-rights-act-1985", "4", ""⟩, "section 4"⟩,
  ⟨⟨"intelligence-organisations-restriction-of-rights-act-1985", "6", "(2)"⟩, ⟨"intelligence-organisations-restriction-of-rights-act-1985", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"intelligence-organisations-restriction-of-rights-act-1985", "7", "(2)"⟩, ⟨"intelligence-organisations-restriction-of-rights-act-1985", "2", ""⟩, "section 2"⟩,
  ⟨⟨"intelligence-organisations-restriction-of-rights-act-1985", "7", "(2)"⟩, ⟨"intelligence-organisations-restriction-of-rights-act-1985", "6", ""⟩, "section 6"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IntelligenceOrganisationsRestrictionOfRightsAct1985
