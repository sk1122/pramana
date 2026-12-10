import IndiaLaw.Corpus.R.MuslimWomenProtectionOfRightsOnMarriageAct2019

namespace IndiaLaw.Corpus.R.MuslimWomenProtectionOfRightsOnMarriageAct2019
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"muslim-women-protection-of-rights-on-marriage-act-2019", "2", "(a)"⟩, ⟨"information-technology-act-2000", "2", "(1)(r)"⟩, "clause (r) of sub-section (1) of section 2 of the Information Technology Act, 2000"⟩,
  ⟨⟨"muslim-women-protection-of-rights-on-marriage-act-2019", "4", ""⟩, ⟨"muslim-women-protection-of-rights-on-marriage-act-2019", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.MuslimWomenProtectionOfRightsOnMarriageAct2019
