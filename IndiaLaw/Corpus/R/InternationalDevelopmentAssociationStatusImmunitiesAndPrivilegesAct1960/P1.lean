import IndiaLaw.Corpus.R.InternationalDevelopmentAssociationStatusImmunitiesAndPrivilegesAct1960

namespace IndiaLaw.Corpus.R.InternationalDevelopmentAssociationStatusImmunitiesAndPrivilegesAct1960
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"international-development-association-status-immunities-and-privileges-act-1960", "5", ""⟩, ⟨"international-development-association-status-immunities-and-privileges-act-1960", "3", "(2)"⟩, "sub-section (2) of section 3"⟩,
  ⟨⟨"international-development-association-status-immunities-and-privileges-act-1960", "5", ""⟩, ⟨"international-development-association-status-immunities-and-privileges-act-1960", "4", ""⟩, "section 4"⟩,
  ⟨⟨"international-development-association-status-immunities-and-privileges-act-1960", "5", ""⟩, ⟨"international-development-association-status-immunities-and-privileges-act-1960", "3", ""⟩, "section 3"⟩,
  ⟨⟨"international-development-association-status-immunities-and-privileges-act-1960", "5", ""⟩, ⟨"international-development-association-status-immunities-and-privileges-act-1960", "1", ""⟩, "Section 1"⟩,
  ⟨⟨"international-development-association-status-immunities-and-privileges-act-1960", "5", ""⟩, ⟨"international-development-association-status-immunities-and-privileges-act-1960", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"international-development-association-status-immunities-and-privileges-act-1960", "5", "(iii)"⟩, ⟨"international-development-association-status-immunities-and-privileges-act-1960", "3", ""⟩, "Section 3"⟩,
  ⟨⟨"international-development-association-status-immunities-and-privileges-act-1960", "5", "(iii)"⟩, ⟨"international-development-association-status-immunities-and-privileges-act-1960", "4", ""⟩, "Section 4"⟩,
  ⟨⟨"international-development-association-status-immunities-and-privileges-act-1960", "5", "(iii)"⟩, ⟨"international-development-association-status-immunities-and-privileges-act-1960", "5", ""⟩, "Section 5"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.InternationalDevelopmentAssociationStatusImmunitiesAndPrivilegesAct1960
